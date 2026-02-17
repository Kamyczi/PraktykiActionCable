Rails.application.routes.draw do
  mount ActionCable.server => '/cable'

  get "up" => "rails/health#show", as: :rails_health_check

  root "homiki#index"

  get "homiki/lista"
  get "homiki/dodaj"
  post "homiki/utworz"

  get "homiki.json", to: "homiki#json"
end