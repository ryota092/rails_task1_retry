class Schedule < ApplicationRecord
	#タイトル必須、20文字以内
	validates :title, presence: true, length: { maximum:20 }
	
	#開始日、終了日必須
	validates :start_date, presence:true
	validates :end_date, presence:true

	#終了日は開始日以降
	validate :end_date_after_start_date

	#メモは500文字以内
	validates :memo, length: {maximum: 500}

	def end_date_after_start_date
		return if end_date.blank? || start_date.blank?

		if end_date < start_date
			errors.add(:end_date, "は開始日以降の日付を指定してください")
		end
	end
end
