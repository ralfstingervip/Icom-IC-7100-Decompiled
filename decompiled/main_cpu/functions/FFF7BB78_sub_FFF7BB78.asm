; ============================================================================
; Function: sub_FFF7BB78
; Address:  0xFFF7BB78 - 0xFFF7BBF0 (size=120 bytes, chunks=1)
; Callers (16):
;   <- 0xFFF19C26 (isr_vec_104) [Code_Near_Call]
;   <- 0xFFF19C3A (isr_vec_104) [Code_Near_Call]
;   <- 0xFFF19C50 (isr_vec_104) [Code_Near_Call]
;   <- 0xFFF19C68 (isr_vec_104) [Code_Near_Call]
;   <- 0xFFF19C82 (isr_vec_104) [Code_Near_Call]
;   <- 0xFFF19C9B (isr_vec_104) [Code_Near_Call]
;   <- 0xFFF544C1 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF5B2EE (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B316 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5C8B6 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C9CD (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5CA48 (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF7C9D4 (sub_FFF7C919) [Code_Near_Call]
;   <- 0xFFF7CA03 (sub_FFF7C919) [Code_Near_Call]
;   <- 0xFFF7CA2A (sub_FFF7C919) [Code_Near_Call]
;   <- 0xFFF7CA3E (sub_FFF7C919) [Code_Near_Call]
; ============================================================================

sub_FFF7BB78:
  ; XREF IN: 0xFFF19C26(Code_Near_Call), 0xFFF19C3A(Code_Near_Call), 0xFFF19C50(Code_Near_Call), 0xFFF19C68(Code_Near_Call), 0xFFF19C82(Code_Near_Call), 0xFFF19C9B(Code_Near_Call), 0xFFF544C1(Code_Near_Call), 0xFFF5B2EE(Code_Near_Call), ... (+8)
  FFF7BB78  6E67              pushm   r6-r7
  FFF7BB7A  FB720000F07F      mov.l   #7FF00000h, r7
  FFF7BB80  EF2E              mov.l   r2, r14
  FFF7BB82  EF4F              mov.l   r4, r15
  FFF7BB84  FF4572            and     r7, r2, r5
  FFF7BB87  FF4674            and     r7, r4, r6
  FFF7BB8A  7722FFFF0F        and     #0FFFFFh, r2
  FFF7BB8F  7724FFFF0F        and     #0FFFFFh, r4
  FFF7BB94  4775              cmp     r7, r5
  FFF7BB96  2037              beq.b   loc_FFF7BBCD  ; XREF OUT: 0xFFF7BBCD:loc_FFF7BBCD
loc_FFF7BB98:
  ; XREF IN: 0xFFF7BBCF(Code_Near_Jump)
  FFF7BB98  4776              cmp     r7, r6
  FFF7BB9A  203C              beq.b   loc_FFF7BBD6  ; XREF OUT: 0xFFF7BBD6:loc_FFF7BBD6
loc_FFF7BB9C:
  ; XREF IN: 0xFFF7BBD8(Code_Near_Jump)
  FFF7BB9C  6105              cmp     #0, r5
  FFF7BB9E  2041              beq.b   loc_FFF7BBDF  ; XREF OUT: 0xFFF7BBDF:loc_FFF7BBDF
loc_FFF7BBA0:
  ; XREF IN: 0xFFF7BBE1(Code_Near_Jump), 0xFFF7BBE5(Code_Near_Jump), 0xFFF7BBE9(Code_Near_Jump)
  FFF7BBA0  EFF7              mov.l   r15, r7
  FFF7BBA2  FC37E7            xor     r14, r7
  FFF7BBA5  2720              bn.b    loc_FFF7BBC5  ; XREF OUT: 0xFFF7BBC5:loc_FFF7BBC5
  FFF7BBA7  7DFE              btst    #1Fh, r14
  FFF7BBA9  210E              bne.b   loc_FFF7BBB7  ; XREF OUT: 0xFFF7BBB7:loc_FFF7BBB7
  FFF7BBAB  FC0331            sbb     r3, r1
  FFF7BBAE  FC03FE            sbb     r15, r14
  FFF7BBB1  FCDB13            scltu.l r1
  FFF7BBB4  3F6702            rtsd    #8, r6-r7
loc_FFF7BBB7:
  ; XREF IN: 0xFFF7BBA9(Code_Near_Jump)
  FFF7BBB7  7FB0              clrpsw  c
  FFF7BBB9  FC0313            sbb     r1, r3
  FFF7BBBC  FC03EF            sbb     r14, r15
  FFF7BBBF  FCDB13            scltu.l r1
  FFF7BBC2  3F6702            rtsd    #8, r6-r7
loc_FFF7BBC5:
  ; XREF IN: 0xFFF7BBA5(Code_Near_Jump)
  FFF7BBC5  610F              cmp     #0, r15
  FFF7BBC7  FCDB16            scpz.l  r1
  FFF7BBCA  3F6702            rtsd    #8, r6-r7
loc_FFF7BBCD:
  ; XREF IN: 0xFFF7BB96(Code_Near_Jump)
  FFF7BBCD  5712              or      r1, r2
  FFF7BBCF  20C9              beq.b   loc_FFF7BB98  ; XREF OUT: 0xFFF7BB98:loc_FFF7BB98
  FFF7BBD1  6611              mov.l   #1, r1
  FFF7BBD3  3F6702            rtsd    #8, r6-r7
loc_FFF7BBD6:
  ; XREF IN: 0xFFF7BB9A(Code_Near_Jump)
  FFF7BBD6  5734              or      r3, r4
  FFF7BBD8  20C4              beq.b   loc_FFF7BB9C  ; XREF OUT: 0xFFF7BB9C:loc_FFF7BB9C
  FFF7BBDA  6611              mov.l   #1, r1
  FFF7BBDC  3F6702            rtsd    #8, r6-r7
loc_FFF7BBDF:
  ; XREF IN: 0xFFF7BB9E(Code_Near_Jump)
  FFF7BBDF  6106              cmp     #0, r6
  FFF7BBE1  21BF              bne.b   loc_FFF7BBA0  ; XREF OUT: 0xFFF7BBA0:loc_FFF7BBA0
  FFF7BBE3  5712              or      r1, r2
  FFF7BBE5  21BB              bne.b   loc_FFF7BBA0  ; XREF OUT: 0xFFF7BBA0:loc_FFF7BBA0
  FFF7BBE7  5734              or      r3, r4
  FFF7BBE9  21B7              bne.b   loc_FFF7BBA0  ; XREF OUT: 0xFFF7BBA0:loc_FFF7BBA0
  FFF7BBEB  6611              mov.l   #1, r1
  FFF7BBED  3F6702            rtsd    #8, r6-r7
