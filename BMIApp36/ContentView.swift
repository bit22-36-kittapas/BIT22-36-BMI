//
//  ContentView.swift
//  BMIApp36
//
//  Created by USER922-36 on 22/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State var weight = ""
    @State var height = ""
    
    @State var result:Double = 0
    @State var resultText = ""
    
    func CalBMI(){
        let w = Double(weight) ?? 0
        let h = Double(height) ?? 0
        var hm:Double = 0
        hm = h/100
        
        result = w/(hm*hm)
        if(result < 18.5){
            resultText = "ผอม"
        }else if(result < 22.99){
            resultText = "ปกติ"
        }
    }
    
    var body: some View {
        ZStack{
            LinearGradient(colors: [.blue,.yellow], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack{
                Text("BMI Calculator")
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("คำนวณดัชนีมวลกาย")
                    .foregroundStyle(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                HStack{
                    Text("น้ำหนัก (kg)")
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกนํ้าหนัก", text: $weight)
                        .padding()
                        .background(.white)
                        .cornerRadius(12)
                }
                HStack{
                    Text("ส่วนสูง (cm)")
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกส่วนสูง", text: $height)
                        .padding()
                        .background(.white)
                        .cornerRadius(12)
                }
                Button(action: {
                    CalBMI()
                }, label: {
                    Text("คำนวณ BMI")
                        .padding()
                        .frame(maxWidth: .infinity)
                })
                .buttonStyle(.borderedProminent)
                
                VStack{
                    Text("ผลลัพธ์")
                        .foregroundStyle(.white)
                    Text("\(result)")
                        .foregroundStyle(.white)
                        .font(.title)
                    Text("\(resultText)")
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                }
                .padding()
                .background(.blue)
                .cornerRadius(12)
                VStack{
                    Text("เกณฑ์การแปรผล")
                        .foregroundStyle(.white)
                    
                    HStack{
                        VStack{
                            Text("<18.5")
                            Text("18.5-22.99")
                            Text("23-24.99")
                            Text("25-29.99")
                            Text("30-39.99")
                            Text(">40")
                        }.foregroundStyle(.white)
                        VStack{
                            Text("ผอม")
                            Text("ปกติ")
                            Text("ท้วม")
                            Text("อ้วน")
                            Text("อ้วนมาก")
                            Text("อ้วนมากๆ")
                        }.foregroundStyle(.white)
                        VStack{
                            Text("+")
                            Text("น้อย")
                            Text("+")
                            Text("++")
                            Text("+++")
                            Text("++++")
                        }.foregroundStyle(.white)
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding()
                .background(.white.opacity(0.2))
                .cornerRadius(12)
               
                
            }.padding()
        }
    }
}

#Preview {
    ContentView()
}
