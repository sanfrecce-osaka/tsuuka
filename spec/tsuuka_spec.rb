# frozen_string_literal: true

RSpec.describe Tsuuka do
  describe '.exists?' do
    subject { Tsuuka.exists?(**args) }

    context '' do
      let(:args) { { code: 'JPY' } }

      it '' do
        expect(subject).to eq true
      end
    end

    context '' do
      let(:args) { { code: 'USA' } }

      it '' do
        expect(subject).to eq false
      end
    end
  end

  describe '.codes' do
    subject { Tsuuka.codes }

    it '' do
      expect(subject.length).to eq 179
    end

    it '' do
      expect(subject).to all be_a(String)
    end
  end

  describe '.find' do
    subject { Tsuuka.find(code) }

    context '' do
      let(:code) { 'EUR' }

      it '' do
        expect(subject).to be_a Tsuuka::Currency
      end

      it '' do
        expect(subject.countries).to eq [
          'ÅLAND ISLANDS', 'ANDORRA', 'AUSTRIA', 'BELGIUM', 'CROATIA', 'CYPRUS', 'ESTONIA', 'EUROPEAN UNION',
          'FINLAND', 'FRANCE', 'FRENCH GUIANA', 'FRENCH SOUTHERN TERRITORIES (THE)', 'GERMANY', 'GREECE',
          'GUADELOUPE', 'HOLY SEE (THE)', 'IRELAND', 'ITALY', 'LATVIA', 'LITHUANIA', 'LUXEMBOURG', 'MALTA',
          'MARTINIQUE', 'MAYOTTE', 'MONACO', 'MONTENEGRO', 'NETHERLANDS (THE)', 'PORTUGAL', 'RÉUNION',
          'SAINT BARTHÉLEMY', 'SAINT MARTIN (FRENCH PART)', 'SAINT PIERRE AND MIQUELON', 'SAN MARINO',
          'SLOVAKIA', 'SLOVENIA', 'SPAIN'
        ]
      end

      it '' do
        expect(subject.name).to eq 'Euro'
      end

      it '' do
        expect(subject.code).to eq 'EUR'
      end

      it '' do
        expect(subject.number).to eq '978'
      end

      it '' do
        expect(subject.minor_units).to eq '2'
      end
    end

    context '' do
      let(:code) { 'EUT' }

      it '' do
        expect { subject }.to raise_error Tsuuka::NotFound
      end
    end
  end
end
