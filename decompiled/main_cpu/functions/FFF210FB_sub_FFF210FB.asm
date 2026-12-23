; ============================================================================
; Function: sub_FFF210FB
; Address:  0xFFF210FB - 0xFFF21170 (size=117 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF083A8 (sub_FFF08385) [Code_Near_Call]
;   <- 0xFFF210B2 (sub_FFF21097) [Code_Near_Call]
;   <- 0xFFF210E0 (sub_FFF210C1) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF3AA82 (sub_FFF3AA82) [Code_Near_Call]
;   -> 0xFFF05B32 (sub_FFF05B32) [Code_Near_Call]
;   -> 0xFFF3DBA9 (sub_FFF3DBA9) [Code_Near_Call]
;   -> 0xFFF3DAA5 (sub_FFF3DAA5) [Code_Near_Call]
;   -> 0xFFF3D39D (sub_FFF3D39D) [Code_Near_Call]
;   -> 0xFFF3D1FB (sub_FFF3D1FB) [Code_Near_Call]
; ============================================================================

sub_FFF210FB:
  ; XREF IN: 0xFFF083A8(Code_Near_Call), 0xFFF210B2(Code_Near_Call), 0xFFF210E0(Code_Near_Call)
  FFF210FB  6E67              pushm   r6-r7
  FFF210FD  EF17              mov.l   r1, r7
  FFF210FF  EF26              mov.l   r2, r6
  FFF21101  05D55C01          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF21105  6101              cmp     #0, r1
  FFF21107  2121              bne.b   loc_FFF21128  ; XREF OUT: 0xFFF21128:loc_FFF21128
  FFF21109  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2110F  F55732            btst    #7, 32h[r5].b
  FFF21112  2016              beq.b   loc_FFF21128  ; XREF OUT: 0xFFF21128:loc_FFF21128
  FFF21114  FB421DD90000      mov.l   #byte_D91D, r4  ; XREF OUT: 0x0000D91D:byte_D91D
  FFF2111A  5845              movu.b  [r4], r5
  FFF2111C  6105              cmp     #0, r5
  FFF2111E  204F              beq.b   loc_FFF2116D  ; XREF OUT: 0xFFF2116D:loc_FFF2116D
  FFF21120  05629901          bsr.a   sub_FFF3AA82  ; XREF OUT: 0xFFF3AA82:sub_FFF3AA82
  FFF21124  6101              cmp     #0, r1
  FFF21126  2147              bne.b   loc_FFF2116D  ; XREF OUT: 0xFFF2116D:loc_FFF2116D
loc_FFF21128:
  ; XREF IN: 0xFFF21107(Code_Near_Jump), 0xFFF21112(Code_Near_Jump)
  FFF21128  050A4AFE          bsr.a   sub_FFF05B32  ; XREF OUT: 0xFFF05B32:sub_FFF05B32
  FFF2112C  6101              cmp     #0, r1
  FFF2112E  213F              bne.b   loc_FFF2116D  ; XREF OUT: 0xFFF2116D:loc_FFF2116D
  FFF21130  FB4233BF0000      mov.l   #byte_BF33, r4  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF21136  B04D              movu.b  1[r4], r5
  FFF21138  6105              cmp     #0, r5
  FFF2113A  2133              bne.b   loc_FFF2116D  ; XREF OUT: 0xFFF2116D:loc_FFF2116D
  FFF2113C  6611              mov.l   #1, r1
  FFF2113E  5B66              movu.b  r6, r6
  FFF21140  0569CA01          bsr.a   sub_FFF3DBA9  ; XREF OUT: 0xFFF3DBA9:sub_FFF3DBA9
  FFF21144  6106              cmp     #0, r6
  FFF21146  2014              beq.b   loc_FFF2115A  ; XREF OUT: 0xFFF2115A:loc_FFF2115A
  FFF21148  FB4233BF0000      mov.l   #byte_BF33, r4  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF2114E  5845              movu.b  [r4], r5
  FFF21150  6105              cmp     #0, r5
  FFF21152  10                beq.s   loc_FFF2115A  ; XREF OUT: 0xFFF2115A:loc_FFF2115A
  FFF21153  0552C901          bsr.a   sub_FFF3DAA5  ; XREF OUT: 0xFFF3DAA5:sub_FFF3DAA5
  FFF21157  3F6702            rtsd    #8, r6-r7
loc_FFF2115A:
  ; XREF IN: 0xFFF21146(Code_Near_Jump), 0xFFF21152(Code_Near_Jump)
  FFF2115A  5B77              movu.b  r7, r7
  FFF2115C  6107              cmp     #0, r7
  FFF2115E  10                beq.s   loc_FFF21166  ; XREF OUT: 0xFFF21166:loc_FFF21166
  FFF2115F  053EC201          bsr.a   sub_FFF3D39D  ; XREF OUT: 0xFFF3D39D:sub_FFF3D39D
  FFF21163  3F6702            rtsd    #8, r6-r7
loc_FFF21166:
  ; XREF IN: 0xFFF2115E(Code_Near_Jump)
  FFF21166  0595C001          bsr.a   sub_FFF3D1FB  ; XREF OUT: 0xFFF3D1FB:sub_FFF3D1FB
  FFF2116A  3F6702            rtsd    #8, r6-r7
loc_FFF2116D:
  ; XREF IN: 0xFFF2111E(Code_Near_Jump), 0xFFF21126(Code_Near_Jump), 0xFFF2112E(Code_Near_Jump), 0xFFF2113A(Code_Near_Jump)
  FFF2116D  3F6702            rtsd    #8, r6-r7
