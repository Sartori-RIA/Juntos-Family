class Ability
  include CanCan::Ability

  def initialize(user, participant: nil)
    if user
      organizer_abilities(user)
    elsif participant
      guest_abilities(participant)
    end
  end

  private

  def organizer_abilities(user)
    can :create, Event
    can :manage, Event, user_id: user.id
    can :manage, Participant, event: { user_id: user.id }
    can :manage, Draw, event: { user_id: user.id }
    can :manage, DrawExclusion, event: { user_id: user.id }
  end

  def guest_abilities(participant)
    can :read, Participant, id: participant.id
    can :update, Participant, id: participant.id
    can :manage, Wishlist, participant_id: participant.id
    can :manage, WishlistItem, wishlist: { participant_id: participant.id }
  end
end
