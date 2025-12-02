import Foundation

// 챌린지 데이터 모델
struct Challenge: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let imageName: String // 시스템 아이콘 이름 (예: "figure.run")
    let color: String // 색상 테마
}

// 더미 데이터 (3가지 옵션)
let sampleChallenges = [
    Challenge(title: "가벼운 러닝", description: "주 3회 30분 가볍게 달리기", imageName: "figure.run", color: "Blue"),
    Challenge(title: "근력 강화", description: "매일 푸쉬업 50회 도전", imageName: "figure.strengthtraining.traditional", color: "Purple"),
    Challenge(title: "유연성 기르기", description: "아침 요가 스트레칭 20분", imageName: "figure.mind.and.body", color: "Green")
]
