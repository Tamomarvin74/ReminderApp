//
//  ContentView.swift
//  ReminderLocationApp
//
//  Created by Tamo Marvin Achiri   on 9/14/25.
//

import SwiftUI
 
 
import CoreLocation

struct ContentView: View {
    @StateObject var locationManager = LocationManager()
    @StateObject var viewModel = ReminderViewModel()

    @State private var showMap = false
    @State private var showAlert = false

     let waspitoGreen = Color(red: 0.09, green: 0.65, blue: 0.38)

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
 
                HStack {
                    Image(systemName: "bell.circle.fill")
                        .resizable().frame(width: 44, height: 44)
                        .padding(8).background(waspitoGreen).foregroundColor(.white)
                        .clipShape(Circle())

                    VStack(alignment: .leading) {
                        Text("Waspito Reminders").font(.headline)
                        Text("Location & time reminders").font(.caption).foregroundColor(.gray)
                    }
                    Spacer()
                }
                .padding(.horizontal)

                 VStack(spacing: 12) {
                    TextField("Enter reminder", text: $viewModel.title)
                        .padding(12)
                        .background(Color.white).cornerRadius(8)
                        .shadow(color: .black.opacity(0.06), radius: 4, x: 0, y: 2)

                    DatePicker("When", selection: $viewModel.date, displayedComponents: [.date, .hourAndMinute])
                        .labelsHidden()
                        .padding(.horizontal)

                    HStack {
                        Button {
                            showMap = true
                        } label: {
                            HStack { Image(systemName: "map.fill"); Text("Pick Location") }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(waspitoGreen)
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }

                        Button {
                            viewModel.addReminder()
                            if viewModel.alertMessage != nil { showAlert = true }
                        } label: {
                            HStack { Image(systemName: "plus.circle"); Text("Add") }
                                .padding()
                                .frame(width: 100)
                                .background(Color.white)
                                .foregroundColor(waspitoGreen)
                                .cornerRadius(8)
                                .overlay(RoundedRectangle(cornerRadius: 8).stroke(waspitoGreen, lineWidth: 2))
                        }
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)

                 List {
                    ForEach(viewModel.reminders) { reminder in
                        NavigationLink(destination: ReminderDetailView(reminder: reminder)) {
                            VStack(alignment: .leading) {
                                Text(reminder.title).font(.headline)
                                HStack { Text(reminder.date, style: .date); Text(reminder.date, style: .time) }
                                    .font(.subheadline).foregroundColor(.gray)
                                if let lat = reminder.latitude, let lon = reminder.longitude {
                                    Text("Location: \(String(format: "%.4f", lat)), \(String(format: "%.4f", lon))")
                                        .font(.caption).foregroundColor(.secondary)
                                }
                            }
                            .padding(.vertical, 6)
                        }
                    }
                    .onDelete(perform: delete)
                }

                Spacer()
            }
            .navigationTitle("Reminders")
            .toolbar { EditButton() }
            .sheet(isPresented: $showMap) {
                MapPickerView(coordinate: $viewModel.selectedCoordinate)
            }
            .alert(isPresented: $showAlert) {
                Alert(title: Text("Hold on"), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text("OK")) {
                    viewModel.alertMessage = nil
                })
            }
        }
        .accentColor(waspitoGreen)
        .onChange(of: viewModel.alertMessage) { new in
            showAlert = new != nil
        }
        .onAppear {
             _ = locationManager
        }
    }

    func delete(at offsets: IndexSet) {
        viewModel.reminders.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
