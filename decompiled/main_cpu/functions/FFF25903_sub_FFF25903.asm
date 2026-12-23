; ============================================================================
; Function: sub_FFF25903
; Address:  0xFFF25903 - 0xFFF2596A (size=103 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2667B (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
; ============================================================================

sub_FFF25903:
  ; XREF IN: 0xFFF2667B(Code_Near_Call)
  FFF25903  7EA6              push.l  r6
  FFF25905  5B22              movu.b  r2, r2
  FFF25907  6102              cmp     #0, r2
  FFF25909  215E              bne.b   loc_FFF25967  ; XREF OUT: 0xFFF25967:loc_FFF25967
  FFF2590B  5B11              movu.b  r1, r1
  FFF2590D  6101              cmp     #0, r1
  FFF2590F  2019              beq.b   loc_FFF25928  ; XREF OUT: 0xFFF25928:loc_FFF25928
  FFF25911  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF25917  F55701            btst    #7, 1[r5].b
  FFF2591A  204D              beq.b   loc_FFF25967  ; XREF OUT: 0xFFF25967:loc_FFF25967
  FFF2591C  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25922  F1562A            bset    #6, 2Ah[r5].b
  FFF25925  3F6601            rtsd    #4, r6-r6
loc_FFF25928:
  ; XREF IN: 0xFFF2590F(Code_Near_Jump)
  FFF25928  05B57DFF          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF2592C  6606              mov.l   #0, r6
  FFF2592E  6111              cmp     #1, r1
  FFF25930  2115              bne.b   loc_FFF25945  ; XREF OUT: 0xFFF25945:loc_FFF25945
  FFF25932  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF25938  B1B4              movu.b  6[r3], r4
  FFF2593A  FB52D2B6F9FF      mov.l   #unk_FFF9B6D2, r5  ; XREF OUT: 0xFFF9B6D2:unk_FFF9B6D2
  FFF25940  FEC456            movu.b  [r4, r5], r6
  FFF25943  2E0E              bra.b   loc_FFF25951  ; XREF OUT: 0xFFF25951:loc_FFF25951
loc_FFF25945:
  ; XREF IN: 0xFFF25930(Code_Near_Jump)
  FFF25945  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2594B  F55701            btst    #7, 1[r5].b
  FFF2594E  13                beq.s   loc_FFF25951  ; XREF OUT: 0xFFF25951:loc_FFF25951
  FFF2594F  6616              mov.l   #1, r6
loc_FFF25951:
  ; XREF IN: 0xFFF25943(Code_Near_Jump), 0xFFF2594E(Code_Near_Jump)
  FFF25951  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25957  593429            movu.b  29h[r3], r4
  FFF2595A  6436              and     #3, r6
  FFF2595C  7624E700          and     #0E7h, r4
  FFF25960  6C36              shll    #3, r6
  FFF25962  5764              or      r6, r4
  FFF25964  C73429            mov.b   r4, 29h[r3]
loc_FFF25967:
  ; XREF IN: 0xFFF25909(Code_Near_Jump), 0xFFF2591A(Code_Near_Jump)
  FFF25967  3F6601            rtsd    #4, r6-r6
