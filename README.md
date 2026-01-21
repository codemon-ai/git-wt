# git-wt

Git Worktree를 쉽게 생성하는 CLI 도구

## 설치

```bash
curl -fsSL https://raw.githubusercontent.com/codemon-ai/git-wt/main/install.sh | bash
```

또는 직접 다운로드:

```bash
mkdir -p ~/.local/bin
curl -fsSL https://raw.githubusercontent.com/codemon-ai/git-wt/main/git-wt -o ~/.local/bin/git-wt
chmod +x ~/.local/bin/git-wt
```

## 사용법

```bash
# 이름 지정
git-wt my-feature

# 랜덤 이름 자동 생성
git-wt

# 도움말
git-wt --help
```

## 동작 방식

- 현재 브랜치를 기준으로 `wt/{name}` 브랜치 생성
- 워크트리는 `../{repo-name}-wt-{name}` 경로에 생성
- 이름 미지정 시 형용사-명사 조합으로 랜덤 생성 (예: `swift-oak`)

## 예시

```bash
$ cd ~/projects/my-app
$ git-wt feature-auth

Creating worktree...
  Repository:    my-app
  Base branch:   main
  New branch:    wt/feature-auth
  Path:          /Users/you/projects/my-app-wt-feature-auth

✓ Worktree created successfully!

To switch to the new worktree:
  cd /Users/you/projects/my-app-wt-feature-auth

To remove later:
  git worktree remove /Users/you/projects/my-app-wt-feature-auth
```

## 워크트리 관리

```bash
# 모든 워크트리 확인
git worktree list

# 워크트리 삭제
git worktree remove ../my-app-wt-feature-auth

# 브랜치도 함께 삭제
git branch -d wt/feature-auth
```

## 라이선스

MIT
