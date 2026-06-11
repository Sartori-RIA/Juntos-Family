class Ability
  include CanCan::Ability

  def initialize(user, participant: nil)
    guest_abilities(participant) if participant

    return unless user

    can :read, :my_invites
    can :update, User, id: user.id
    can :destroy, User, id: user.id unless user.admin?
    organizer_abilities(user)
    invitee_abilities(user)
    admin_abilities(user) if user.admin?
  end

  private

  def organizer_abilities(user)
    can :create, Event if Users::EventEntitlement.new(user).can_create_event?
    can :manage, Event, user_id: user.id
    can :manage, Participant, event: { user_id: user.id }
    can :manage, Draw, event: { user_id: user.id }
    can :manage, DrawExclusion, event: { user_id: user.id }
  end

  def invitee_abilities(user)
    linked_participants = Participant.for_user(user)
    linked_participant_ids = linked_participants.select(:id)
    linked_event_ids = linked_participants.distinct.pluck(:event_id)

    can :read, Event, id: linked_event_ids if linked_event_ids.any?
    can :read, Participant, id: linked_participant_ids
    can :update, Participant, id: linked_participant_ids
    can :manage, Wishlist, participant_id: linked_participant_ids
    can :manage, WishlistItem, wishlist: { participant_id: linked_participant_ids }
  end

  def guest_abilities(participant)
    can :read, Participant, id: participant.id
    can :update, Participant, id: participant.id
    can :manage, Wishlist, participant_id: participant.id
    can :manage, WishlistItem, wishlist: { participant_id: participant.id }
  end

  def admin_abilities(_user)
    can :manage, :admin_dashboard
  end
end
