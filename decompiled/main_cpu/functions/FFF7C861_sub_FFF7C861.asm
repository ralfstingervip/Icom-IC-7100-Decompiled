; ============================================================================
; Function: sub_FFF7C861
; Address:  0xFFF7C861 - 0xFFF7C8D9 (size=120 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7ADE4 (sub_FFF7ADB7) [Code_Near_Call]
;   <- 0xFFF7AFEA (sub_FFF7AFB4) [Code_Near_Call]
; ============================================================================

sub_FFF7C861:
  ; XREF IN: 0xFFF7ADE4(Code_Near_Call), 0xFFF7AFEA(Code_Near_Call)
  FFF7C861  6E67              pushm   r6-r7
  FFF7C863  FB720000F07F      mov.l   #7FF00000h, r7
  FFF7C869  EF2E              mov.l   r2, r14
  FFF7C86B  EF4F              mov.l   r4, r15
  FFF7C86D  FF4572            and     r7, r2, r5
  FFF7C870  FF4674            and     r7, r4, r6
  FFF7C873  7722FFFF0F        and     #0FFFFFh, r2
  FFF7C878  7724FFFF0F        and     #0FFFFFh, r4
  FFF7C87D  4775              cmp     r7, r5
  FFF7C87F  2037              beq.b   loc_FFF7C8B6  ; XREF OUT: 0xFFF7C8B6:loc_FFF7C8B6
loc_FFF7C881:
  ; XREF IN: 0xFFF7C8B8(Code_Near_Jump)
  FFF7C881  4776              cmp     r7, r6
  FFF7C883  203C              beq.b   loc_FFF7C8BF  ; XREF OUT: 0xFFF7C8BF:loc_FFF7C8BF
loc_FFF7C885:
  ; XREF IN: 0xFFF7C8C1(Code_Near_Jump)
  FFF7C885  6105              cmp     #0, r5
  FFF7C887  2041              beq.b   loc_FFF7C8C8  ; XREF OUT: 0xFFF7C8C8:loc_FFF7C8C8
loc_FFF7C889:
  ; XREF IN: 0xFFF7C8CA(Code_Near_Jump), 0xFFF7C8CE(Code_Near_Jump), 0xFFF7C8D2(Code_Near_Jump)
  FFF7C889  EFF7              mov.l   r15, r7
  FFF7C88B  FC37E7            xor     r14, r7
  FFF7C88E  2720              bn.b    loc_FFF7C8AE  ; XREF OUT: 0xFFF7C8AE:loc_FFF7C8AE
  FFF7C890  7DFE              btst    #1Fh, r14
  FFF7C892  210E              bne.b   loc_FFF7C8A0  ; XREF OUT: 0xFFF7C8A0:loc_FFF7C8A0
  FFF7C894  FC0313            sbb     r1, r3
  FFF7C897  FC03EF            sbb     r14, r15
  FFF7C89A  FCDB13            scltu.l r1
  FFF7C89D  3F6702            rtsd    #8, r6-r7
loc_FFF7C8A0:
  ; XREF IN: 0xFFF7C892(Code_Near_Jump)
  FFF7C8A0  7FB0              clrpsw  c
  FFF7C8A2  FC0331            sbb     r3, r1
  FFF7C8A5  FC03FE            sbb     r15, r14
  FFF7C8A8  FCDB13            scltu.l r1
  FFF7C8AB  3F6702            rtsd    #8, r6-r7
loc_FFF7C8AE:
  ; XREF IN: 0xFFF7C88E(Code_Near_Jump)
  FFF7C8AE  610E              cmp     #0, r14
  FFF7C8B0  FCDB16            scpz.l  r1
  FFF7C8B3  3F6702            rtsd    #8, r6-r7
loc_FFF7C8B6:
  ; XREF IN: 0xFFF7C87F(Code_Near_Jump)
  FFF7C8B6  5712              or      r1, r2
  FFF7C8B8  20C9              beq.b   loc_FFF7C881  ; XREF OUT: 0xFFF7C881:loc_FFF7C881
  FFF7C8BA  6601              mov.l   #0, r1
  FFF7C8BC  3F6702            rtsd    #8, r6-r7
loc_FFF7C8BF:
  ; XREF IN: 0xFFF7C883(Code_Near_Jump)
  FFF7C8BF  5734              or      r3, r4
  FFF7C8C1  20C4              beq.b   loc_FFF7C885  ; XREF OUT: 0xFFF7C885:loc_FFF7C885
  FFF7C8C3  6601              mov.l   #0, r1
  FFF7C8C5  3F6702            rtsd    #8, r6-r7
loc_FFF7C8C8:
  ; XREF IN: 0xFFF7C887(Code_Near_Jump)
  FFF7C8C8  6106              cmp     #0, r6
  FFF7C8CA  21BF              bne.b   loc_FFF7C889  ; XREF OUT: 0xFFF7C889:loc_FFF7C889
  FFF7C8CC  5712              or      r1, r2
  FFF7C8CE  21BB              bne.b   loc_FFF7C889  ; XREF OUT: 0xFFF7C889:loc_FFF7C889
  FFF7C8D0  5734              or      r3, r4
  FFF7C8D2  21B7              bne.b   loc_FFF7C889  ; XREF OUT: 0xFFF7C889:loc_FFF7C889
  FFF7C8D4  6611              mov.l   #1, r1
  FFF7C8D6  3F6702            rtsd    #8, r6-r7
