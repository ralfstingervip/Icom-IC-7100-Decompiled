; ============================================================================
; Function: sub_171E
; Address:  0x0000171E - 0x00001760 (size=66 bytes, chunks=1)
; Callers (2):
;   <- 0x0000115E (Boot_Vec_000_Reset) [Code_Near_Call]
;   <- 0x000042D4 (sub_4272) [Code_Near_Call]
; ============================================================================

sub_171E:
  ; XREF IN: 0x0000115E(Code_Near_Call), 0x000042D4(Code_Near_Call)
  0000171E  1888              sub.b   r0l, r0l
  00001720  38E0              mov.b   r0l, @0xFFFFFFE0:8  ; XREF OUT: 0xFFFFFFE0
  00001722  F8E8              mov.b   #0xE8, r0l
  00001724  38F0              mov.b   r0l, @0xFFFFFFF0:8  ; XREF OUT: 0xFFFFFFF0
  00001726  F884              mov.b   #0x84, r0l
  00001728  38E1              mov.b   r0l, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  0000172A  F89D              mov.b   #0x9D, r0l
  0000172C  38F1              mov.b   r0l, @0xFFFFFFF1:8  ; XREF OUT: 0xFFFFFFF1
  0000172E  F880              mov.b   #0x80, r0l
  00001730  38E2              mov.b   r0l, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00001732  F8BF              mov.b   #0xBF, r0l
  00001734  38F2              mov.b   r0l, @0xFFFFFFF2:8  ; XREF OUT: 0xFFFFFFF2
  00001736  1888              sub.b   r0l, r0l
  00001738  38E4              mov.b   r0l, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  0000173A  F83F              mov.b   #0x3F, r0l ; '?'
  0000173C  38F4              mov.b   r0l, @0xFFFFFFF4:8  ; XREF OUT: 0xFFFFFFF4
  0000173E  F840              mov.b   #0x40, r0l ; '@'
  00001740  38E5              mov.b   r0l, @0xFFFFFFE5:8  ; XREF OUT: 0xFFFFFFE5
  00001742  F8C0              mov.b   #0xC0, r0l
  00001744  38F5              mov.b   r0l, @0xFFFFFFF5:8  ; XREF OUT: 0xFFFFFFF5
  00001746  1888              sub.b   r0l, r0l
  00001748  38E7              mov.b   r0l, @0xFFFFFFE7:8  ; XREF OUT: 0xFFFFFFE7
  0000174A  38F7              mov.b   r0l, @0xFFFFFFF7:8  ; XREF OUT: 0xFFFFFFF7
  0000174C  38E9              mov.b   r0l, @0xFFFFFFE9:8  ; XREF OUT: 0xFFFFFFE9
  0000174E  38F9              mov.b   r0l, @0xFFFFFFF9:8  ; XREF OUT: 0xFFFFFFF9
  00001750  F830              mov.b   #0x30, r0l ; '0'
  00001752  38EA              mov.b   r0l, @0xFFFFFFEA:8  ; XREF OUT: 0xFFFFFFEA
  00001754  F8F1              mov.b   #0xF1, r0l
  00001756  38FA              mov.b   r0l, @0xFFFFFFFA:8  ; XREF OUT: 0xFFFFFFFA
  00001758  1888              sub.b   r0l, r0l
  0000175A  38EC              mov.b   r0l, @0xFFFFFFEC:8  ; XREF OUT: 0xFFFFFFEC
  0000175C  38FC              mov.b   r0l, @0xFFFFFFFC:8  ; XREF OUT: 0xFFFFFFFC
  0000175E  5470              rts
