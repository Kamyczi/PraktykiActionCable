class HomikiChannel < ApplicationCable::Channel
  def subscribed
    stream_from "homiki_channel"
  end

  def unsubscribed
  end
end