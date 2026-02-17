class HomikiController < ApplicationController
  PLIK_JSON = Rails.root.join('public', 'data', 'homiki.json')

  def index
  end

  def lista
    @homiki = wczytaj_homiki
  end

  def dodaj
  end

  def utworz
    homiki = wczytaj_homiki

    nowy_homik = {
      id: Time.now.to_i,
      imie: params[:imie],
      wiek: params[:wiek],
      kolor: params[:kolor],
      opis: params[:opis],
      zdjecie: params[:zdjecie],
      data_dodania: Time.now.strftime("%Y-%m-%d %H:%M")
    }

    homiki.unshift(nowy_homik)
    zapisz_homiki(homiki)

    ActionCable.server.broadcast("homiki_channel", nowy_homik)

    redirect_to homiki_lista_path, notice: 'Homik został dodany!'
  end

  def json
    homiki = wczytaj_homiki
    response.headers['Access-Control-Allow-Origin'] = '*'
    render json: homiki
  end

  private

  def wczytaj_homiki
    if File.exist?(PLIK_JSON)
      JSON.parse(File.read(PLIK_JSON))
    else
      []
    end
  end

  def zapisz_homiki(homiki)
    File.write(PLIK_JSON, JSON.pretty_generate(homiki))
  end
end