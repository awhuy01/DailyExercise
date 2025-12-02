import SwiftUI

struct WeeklyChartView: View {
    // 더미 데이터: 요일별 운동 시간(분)
    let workoutData = [
        (day: "월", minutes: 30),
        (day: "화", minutes: 60),
        (day: "수", minutes: 0),
        (day: "목", minutes: 45),
        (day: "금", minutes: 90),
        (day: "토", minutes: 120),
        (day: "일", minutes: 20)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // 차트 제목
            HStack {
                Image(systemName: "chart.bar.fill")
                    .foregroundColor(.blue)
                Text("이번 주 운동 기록")
                    .font(.headline)
                    .fontWeight(.bold)
                Spacer()
                Text("총 6시간 5분")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            // 막대 그래프 영역
            HStack(alignment: .bottom, spacing: 12) {
                ForEach(0..<workoutData.count, id: \.self) { index in
                    VStack {
                        Spacer()
                        
                        // 막대 (Bar)
                        RoundedRectangle(cornerRadius: 6)
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [.blue, .cyan]),
                                    startPoint: .bottom,
                                    endPoint: .top
                                )
                            )
                            // 운동 시간에 비례해서 높이 설정 (최대 높이 150 기준)
                            .frame(height: CGFloat(workoutData[index].minutes) + 10)
                        
                        // 요일 라벨
                        Text(workoutData[index].day)
                            .font(.caption2)
                            .foregroundColor(.gray)
                    }
                }
            }
            .frame(height: 180) // 그래프 전체 높이
        }
        .padding() // 내부 여백
        .background(Color.white) // 흰색 배경 카드
        .cornerRadius(20) // 둥근 모서리
        .shadow(color: .gray.opacity(0.1), radius: 5, x: 0, y: 5) // 그림자 효과
    }
}

#Preview {
    WeeklyChartView()
        .padding()
        .background(Color(uiColor: .systemGroupedBackground))
}
