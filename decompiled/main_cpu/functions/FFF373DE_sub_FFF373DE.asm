; ============================================================================
; Function: sub_FFF373DE
; Address:  0xFFF373DE - 0xFFF3743A (size=92 bytes, chunks=1)
; Callers (85):
;   <- 0xFFF0BCFC (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0BD23 (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0BDB9 (sub_FFF0BDAD) [Code_Near_Call]
;   <- 0xFFF0D3CC (sub_FFF0D3B1) [Code_Near_Call]
;   <- 0xFFF0E3DF (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF10F4F (sub_FFF10F43) [Code_Near_Call]
;   <- 0xFFF21B00 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF233A2 (sub_FFF2338B) [Code_Near_Call]
;   <- 0xFFF23A8C (sub_FFF23A8C) [Code_Near_Call]
;   <- 0xFFF23AA6 (sub_FFF23AA6) [Code_Near_Call]
;   <- 0xFFF372A4 (sub_FFF37293) [Code_Near_Jump]
;   <- 0xFFF3743A (sub_FFF3743A) [Code_Near_Jump]
;   <- 0xFFF37479 (sub_FFF3743C) [Code_Near_Jump]
;   <- 0xFFF37C62 (sub_FFF37C62) [Code_Near_Call]
;   <- 0xFFF37E87 (sub_FFF37E87) [Code_Near_Jump]
;   <- 0xFFF37FF6 (sub_FFF37FEA) [Code_Near_Jump]
;   <- 0xFFF38324 (sub_FFF38315) [Code_Near_Jump]
;   <- 0xFFF38343 (sub_FFF3833C) [Code_Near_Jump]
;   <- 0xFFF38362 (sub_FFF3835B) [Code_Near_Jump]
;   <- 0xFFF383A5 (sub_FFF3837A) [Code_Near_Jump]
;   <- 0xFFF383EE (sub_FFF383DE) [Code_Near_Call]
;   <- 0xFFF38431 (sub_FFF3841F) [Code_Near_Jump]
;   <- 0xFFF3844D (sub_FFF38449) [Code_Near_Jump]
;   <- 0xFFF384AF (sub_FFF3847E) [Code_Near_Jump]
;   <- 0xFFF384CC (sub_FFF384C8) [Code_Near_Jump]
;   <- 0xFFF384F4 (sub_FFF384F4) [Code_Near_Call]
;   <- 0xFFF385C4 (sub_FFF385C4) [Code_Near_Call]
;   <- 0xFFF3860D (sub_FFF3860D) [Code_Near_Call]
;   <- 0xFFF3866C (sub_FFF3866C) [Code_Near_Call]
;   <- 0xFFF3869B (sub_FFF38694) [Code_Near_Jump]
;   <- 0xFFF386BD (sub_FFF386B3) [Code_Near_Call]
;   <- 0xFFF386EE (sub_FFF386EA) [Code_Near_Jump]
;   <- 0xFFF3870D (sub_FFF38706) [Code_Near_Jump]
;   <- 0xFFF3873C (sub_FFF38725) [Code_Near_Jump]
;   <- 0xFFF38764 (sub_FFF38764) [Code_Near_Call]
;   <- 0xFFF3879C (sub_FFF3879C) [Code_Near_Call]
;   <- 0xFFF387C4 (sub_FFF387C4) [Code_Near_Call]
;   <- 0xFFF387EC (sub_FFF387EC) [Code_Near_Call]
;   <- 0xFFF38814 (sub_FFF38814) [Code_Near_Call]
;   <- 0xFFF3884C (sub_FFF3883B) [Code_Near_Jump]
;   <- 0xFFF38879 (sub_FFF3886E) [Code_Near_Jump]
;   <- 0xFFF388B1 (sub_FFF388AA) [Code_Near_Jump]
;   <- 0xFFF38966 (sub_FFF3895F) [Code_Near_Jump]
;   <- 0xFFF3899F (sub_FFF38996) [Code_Near_Jump]
;   <- 0xFFF389C5 (sub_FFF389C1) [Code_Near_Jump]
;   <- 0xFFF38A33 (sub_FFF38A2C) [Code_Near_Jump]
;   <- 0xFFF38BD3 (sub_FFF38BB6) [Code_Near_Call]
;   <- 0xFFF38C18 (sub_FFF38C14) [Code_Near_Jump]
;   <- 0xFFF38C3E (sub_FFF38C30) [Code_Near_Jump]
;   <- 0xFFF38C56 (sub_FFF38C56) [Code_Near_Call]
;   ... (35 more callers)
; Callees (1):
;   -> 0xFFF36EEE (sub_FFF36EEE) [Code_Near_Call]
; ============================================================================

sub_FFF373DE:
  ; XREF IN: 0xFFF0BCFC(Code_Near_Call), 0xFFF0BD23(Code_Near_Call), 0xFFF0BDB9(Code_Near_Call), 0xFFF0D3CC(Code_Near_Call), 0xFFF0E3DF(Code_Near_Call), 0xFFF10F4F(Code_Near_Call), 0xFFF21B00(Code_Near_Call), 0xFFF233A2(Code_Near_Call), ... (+77)
  FFF373DE  7EA6              push.l  r6
  FFF373E0  FB22AC070000      mov.l   #byte_7AC, r2  ; XREF OUT: 0x000007AC:byte_7AC
  FFF373E6  5824              movu.b  [r2], r4
  FFF373E8  6606              mov.l   #0, r6
  FFF373EA  6104              cmp     #0, r4
  FFF373EC  2049              beq.b   loc_FFF37435  ; XREF OUT: 0xFFF37435:loc_FFF37435
  FFF373EE  EF45              mov.l   r4, r5
  FFF373F0  FB3204FEF7FF      mov.l   #unk_FFF7FE04, r3  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF373F6  751530            mul     #30h, r5 ; '0'
  FFF373F9  4B53              add     r5, r3
  FFF373FB  AA3C              mov.l   24h[r3], r4
  FFF373FD  6646              mov.l   #4, r6
  FFF373FF  6104              cmp     #0, r4
  FFF37401  15                beq.s   loc_FFF37406  ; XREF OUT: 0xFFF37406:loc_FFF37406
  FFF37402  AA35              mov.l   20h[r3], r5
  FFF37404  C054              mov.b   [r5], [r4]
loc_FFF37406:
  ; XREF IN: 0xFFF37401(Code_Near_Jump)
  FFF37406  A9B5              mov.l   18h[r3], r5
  FFF37408  6105              cmp     #0, r5
  FFF3740A  15                beq.s   loc_FFF3740F  ; XREF OUT: 0xFFF3740F:loc_FFF3740F
  FFF3740B  7F15              jsr     r5
  FFF3740D  EF16              mov.l   r1, r6
loc_FFF3740F:
  ; XREF IN: 0xFFF3740A(Code_Near_Jump)
  FFF3740F  FB22AC070000      mov.l   #byte_7AC, r2  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37415  5D244B            movu.w  96h[r2], r4
  FFF37418  F82400            mov.b   #0, [r2]
  FFF3741B  7704FFFF00        cmp     #0FFFFh, r4
  FFF37420  200D              beq.b   loc_FFF3742D  ; XREF OUT: 0xFFF3742D:loc_FFF3742D
  FFF37422  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF37428  D354              mov.w   r4, [r5]
  FFF3742A  39C4FA            bsr.w   sub_FFF36EEE  ; XREF OUT: 0xFFF36EEE:sub_FFF36EEE
loc_FFF3742D:
  ; XREF IN: 0xFFF37420(Code_Near_Jump)
  FFF3742D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF37433  F054              bset    #4, [r5].b
loc_FFF37435:
  ; XREF IN: 0xFFF373EC(Code_Near_Jump)
  FFF37435  EF61              mov.l   r6, r1
  FFF37437  3F6601            rtsd    #4, r6-r6
