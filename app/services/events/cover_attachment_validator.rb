# frozen_string_literal: true

module Events
  class CoverAttachmentValidator
    ALLOWED_CONTENT_TYPES = %w[image/jpeg image/png image/webp].freeze
    MAX_BYTE_SIZE = 5.megabytes
    MAX_DIMENSION = 4096

    attr_reader :error_key

    def initialize(attachment)
      @attachment = attachment
      @error_key = nil
    end

    def valid?
      if (change = pending_change)
        validate_change(change)
      elsif (blob = @attachment.blob)
        validate_blob(blob)
      else
        true
      end
    end

    private

    def pending_change
      @attachment.send(:change)
    end

    def validate_change(change)
      attachable = change.attachable
      io, content_type, byte_size = extract_upload_attributes(attachable)
      return reject(:invalid_image) unless io || attachable.is_a?(ActiveStorage::Blob)

      if attachable.is_a?(ActiveStorage::Blob)
        validate_blob(attachable)
      else
        validate_payload(io: io, content_type: content_type, byte_size: byte_size)
      end
    end

    def validate_pending_upload
      validate_change(pending_change)
    end

    def validate_blob(blob)
      validate_payload(
        io: nil,
        content_type: blob.content_type,
        byte_size: blob.byte_size
      ) { blob.open { |file| decode_image(file.path) } }
    end

    def validate_payload(io:, content_type:, byte_size:)
      return reject(:invalid_content_type) unless allowed_content_type?(content_type)
      return reject(:file_too_large) if byte_size.to_i > MAX_BYTE_SIZE

      decoded = block_given? ? yield : decode_upload_io(io)
      decoded ? true : reject(:invalid_image)
    end

    def extract_upload_attributes(attachable)
      case attachable
      when ActionDispatch::Http::UploadedFile, Rack::Test::UploadedFile
        [ attachable.tempfile, attachable.content_type, attachable.size ]
      when Hash
        io = attachable[:io]
        [ io, attachable[:content_type], attachable[:io]&.size ]
      when ActiveStorage::Blob
        [ nil, attachable.content_type, attachable.byte_size ]
      end
    end

    def decode_upload_io(io)
      io.rewind
      return decode_image(io.path) if io.respond_to?(:path) && io.path && File.exist?(io.path)

      decode_image_from_buffer(io.read.tap { io.rewind })
    end

    def decode_image(path)
      image = Vips::Image.new_from_file(path)
      dimensions_ok?(image.width, image.height)
    rescue Vips::Error
      false
    end

    def decode_image_from_buffer(data)
      image = Vips::Image.new_from_buffer(data, "")
      dimensions_ok?(image.width, image.height)
    rescue Vips::Error
      false
    end

    def reject(key)
      @error_key = key
      false
    end

    def allowed_content_type?(content_type)
      ALLOWED_CONTENT_TYPES.include?(content_type)
    end

    def dimensions_ok?(width, height)
      width.positive? &&
        height.positive? &&
        width <= MAX_DIMENSION &&
        height <= MAX_DIMENSION
    end
  end
end
