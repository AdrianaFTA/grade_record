class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
devise :database_authenticatable, :registerable,
 :recoverable, :rememberable, :validatable

  validates :email, presence: true

  # Define roles: student (0) and admin (1)
  ActiveRecord::Enum::ClassMethods.instance_method(:enum).bind(self).call(role: { student: 0, admin: 1 })

  # A user (student) has many grades
  has_many :grades, dependent: :destroy

  # Set student as the default role upon creation
  after_initialize :set_default_role, if: :new_record?

  def set_default_role
    self.role ||= :student
  end
end







