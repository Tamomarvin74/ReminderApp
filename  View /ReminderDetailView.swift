import SwiftUI
import MapKit

struct ReminderDetailView: View {
    let reminder: Reminder
    @State private var region: MKCoordinateRegion

    init(reminder: Reminder) {
        self.reminder = reminder
        if let lat = reminder.latitude, let lon = reminder.longitude {
            _region = State(initialValue: MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: lat, longitude: lon),
                                                             span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)))
        } else {
            _region = State(initialValue: MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 0, longitude: 0),
                                                             span: MKCoordinateSpan(latitudeDelta: 180, longitudeDelta: 180)))
        }
    }

    var body: some View {
        VStack {
            Text(reminder.title).font(.title2).padding(.top, 8)
            Text(reminder.date, style: .date)
            Text(reminder.date, style: .time)

            if let lat = reminder.latitude, let lon = reminder.longitude {
                Map(coordinateRegion: $region, annotationItems: [AnnotatedLocation(id: reminder.id, coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lon))]) { item in
                    MapMarker(coordinate: item.coordinate, tint: .green)
                }
                .frame(height: 300)
                .cornerRadius(12)
                .padding()
            } else {
                Text("No location for this reminder").foregroundColor(.secondary).padding()
            }

            Spacer()
        }
        .navigationTitle("Reminder")
        .navigationBarTitleDisplayMode(.inline)
    }

    struct AnnotatedLocation: Identifiable {
        let id: UUID
        let coordinate: CLLocationCoordinate2D
    }
}

