//
//  ContentView.swift
//  Countdown mobile app
//
//  Created by Hershey on 12/15/25.
// edior then canvas to reopen phone

import SwiftUI

struct ContentView: View {
   //array with all dates
    @State var events: [Item] = []
    @State private var eventName = " "
    @State private var eventDate: Date = Date()
    
   
    
    
    //method to calculate time left
    func timeLeft(c: Date) -> Int
    {
        //gets current date
       let today = Date()
        //uses the correct real-world calendar for the user
        let calendar = Calendar.current
        //this stores the diference between the two dates
        //[.day] asks to only care abt days remaning and then starting point from tdy to the day ur asking
        let components = calendar.dateComponents([.day], from: today, to: c)
        //extract the dfference from components the variable
        //0 is fallback
       var daysLeft = components.day ?? 0
        return daysLeft
    }
    
    //adds new date
    func addEvent()
    {
        var countDown = timeLeft(c: eventDate)
        events.append(Item(event: eventName, date: eventDate, timeLeft: countDown))
    }
    
    
    
    //divide all colors by 255.0 bc swift wants from 0.0 - 1.0
    let skyBlue = Color(red: 0.8235, green: 0.7765, blue: 0.9608)

    var body: some View {
        ZStack{
            Color(skyBlue)
                .ignoresSafeArea()
          
            VStack {
                
                Text("Countdown Timer")
                    .font(.system(size: 40))
                    .fontWeight(.bold)
                //this is a view therefore must be in SWIFT UI also its not a design element nor an action so can't be in the button
                //this add on screen
                VStack{
                    Text("Enter the Event Name")
                    TextField("", text: $eventName) //need dollar sign to update values
                        .textFieldStyle(.roundedBorder)
                    
                    
                    DatePicker(
                        "Select a Date", selection: $eventDate, displayedComponents: .date
                    )
                }
                
                Button(action:{
                   addEvent()
                }){
                    
                    Text("Add Event")
                        .font(.system(size: 20))
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                       
                }
                Text("Current Events")
                //print all dates
                List(events) { e in
                    VStack(alignment:.leading)
                    {
                        Text(e.event)
                        Text(e.date.formatted(date:.abbreviated, time:.omitted))
                        Text("\(e.timeLeft) days left")
                          
                    }
                }
                
                    .font(.system(size:30))
                   
              
              
                
            }
           
            
            
        }
        
    }
}

#Preview {
    ContentView()
}
