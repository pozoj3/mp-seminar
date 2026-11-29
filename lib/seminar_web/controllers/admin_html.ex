defmodule SeminarWeb.Admin.AdminHTML do
  use SeminarWeb, :html

  embed_templates "admin_html/*"

  def po_opcijama(pitanje) do
    Enum.map(pitanje.opcije, fn opcija ->
      {opcija, Enum.count(pitanje.odgovori, &(&1.odgovor == opcija))}
    end)
  end

  def tocno?(%{pitanje: %{tocan_odgovor: nil}}), do: nil
  def tocno?(odgovor), do: odgovor.odgovor == odgovor.pitanje.tocan_odgovor

  def bodovi(sudionik) do
    s_tocnim = Enum.reject(sudionik.odgovori, &is_nil(&1.pitanje.tocan_odgovor))
    tocnih = Enum.count(s_tocnim, &tocno?/1)
    "#{tocnih} / #{length(s_tocnim)}"
  end

  def trajanje(%{kraj: nil}), do: "—"
  def trajanje(s), do: "#{DateTime.diff(s.kraj, s.pocetak)} s"

  def vrijeme(nil), do: "—"
  def vrijeme(dt), do: Calendar.strftime(dt, "%d.%m. %H:%M")
end
