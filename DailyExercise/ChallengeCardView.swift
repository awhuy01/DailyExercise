import SwiftUI

struct ChallengeCardView: View {
    let challenge: Challenge // 데이터 받기
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: challenge.imageName)
                    .font(.title)
                    .foregroundColor(.white)
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundColor(.white.opacity(0.7))
            }
            
            Text(challenge.title)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.white)
            
            Text(challenge.description)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.9))
                .lineLimit(2)
            
            Spacer()
            
            Button(action: {
                // 시작 액션
            }) {
                Text("시작하기")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(Color.blue) // 텍스트 색상
                    .padding(.vertical, 8)
                    .padding(.horizontal, 16)
                    .background(Color.white)
                    .cornerRadius(20)
            }
        }
        .padding()
        .frame(width: 160, height: 200) // 카드 크기 고정
        .background(
            LinearGradient(gradient: Gradient(colors: [Color.blue, Color.purple]), startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .cornerRadius(20)
        .shadow(color: .gray.opacity(0.3), radius: 5, x: 0, y: 5)
    }
}

#Preview {
    ChallengeCardView(challenge: sampleChallenges[0])
}
