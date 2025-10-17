import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [.blue, .white]), startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 50) {
                    VStack(spacing: 15) {
                        Text("Lviv, Ukraine")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                            .shadow(radius: 3)
                        Image(systemName: "cloud.drizzle.fill")
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.white)
                            .frame(width: 120, height: 120)
                            .shadow(radius: 10)
                        Text("3ºC")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .shadow(radius: 3)
                    }
                    HStack(spacing: 25){
                        WeatherDayView(day: "Mon", temperature: "-5ºC", systemImageName: "cloud.snow.fill")
                            WeatherDayView(day: "Tue", temperature: "-3ºC", systemImageName: "cloud.sleet.fill")
                            WeatherDayView(day: "Wed", temperature: "7ºC", systemImageName: "cloud.fill")

                    }
                    Spacer()
                    Button(action: {
                            print("forecast update")
                        }) {
                            Text("Update forecast")
                                .font(.headline)
                                .padding()
                                .background(Color.green.opacity(0.3))
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                        .padding(.top, 20)
                    Spacer()
                }
                .padding(.top, 30)
            }
        }
    }
}

struct WeatherDayView: View {
    let day: String
    let temperature: String
    let systemImageName: String

    var body: some View {
        VStack(spacing: 8) {
            Text(day)
                .font(.system(size: 25))
                .fontWeight(.bold)
                .foregroundColor(.white)
                .shadow(radius: 3)
            
            Image(systemName: systemImageName)
                .resizable()
                .scaledToFit()
                .foregroundColor(.white)
                .frame(width: 60, height: 60)
                .shadow(radius: 10)

            Text(temperature)
                .font(.system(size: 20))
                .fontWeight(.bold)
                .foregroundColor(.white)
                .shadow(radius: 3)
        }
    }
}

#Preview {
    ContentView()
}
