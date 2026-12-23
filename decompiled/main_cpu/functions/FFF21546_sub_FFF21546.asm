; ============================================================================
; Function: sub_FFF21546
; Address:  0xFFF21546 - 0xFFF215BA (size=116 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF21456 (sub_FFF21456) [Code_Near_Call]
;   -> 0xFFF2148C (sub_FFF2148C) [Code_Near_Call]
; ============================================================================

sub_FFF21546:
  ; XREF IN: 0xFFF21531(Data_Offset)
  FFF21546  6E67              pushm   r6-r7
  FFF21548  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF2154E  F55707            btst    #7, 7[r5].b
  FFF21551  2164              bne.b   loc_FFF215B5  ; XREF OUT: 0xFFF215B5:loc_FFF215B5
  FFF21553  B251              movu.b  8[r5], r1
  FFF21555  64F1              and     #0Fh, r1
  FFF21557  0522CFFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF2155B  FB52BEB5F9FF      mov.l   #unk_FFF9B5BE, r5  ; XREF OUT: 0xFFF9B5BE:unk_FFF9B5BE
  FFF21561  FEC156            movu.b  [r1, r5], r6
  FFF21564  EF17              mov.l   r1, r7
  FFF21566  6106              cmp     #0, r6
  FFF21568  204D              beq.b   loc_FFF215B5  ; XREF OUT: 0xFFF215B5:loc_FFF215B5
  FFF2156A  39ECFE            bsr.w   sub_FFF21456  ; XREF OUT: 0xFFF21456:sub_FFF21456
  FFF2156D  FB52D0C20000      mov.l   #byte_C2D0, r5  ; XREF OUT: 0x0000C2D0:byte_C2D0
  FFF21573  EF6F              mov.l   r6, r15
  FFF21575  EF72              mov.l   r7, r2
  FFF21577  5857              movu.b  [r5], r7
  FFF21579  B05E              movu.b  1[r5], r6
loc_FFF2157B:
  ; XREF IN: 0xFFF2158F(Code_Near_Jump), 0xFFF215B0(Code_Near_Jump)
  FFF2157B  6211              add     #1, r1
  FFF2157D  5B11              movu.b  r1, r1
  FFF2157F  6131              cmp     #3, r1
  FFF21581  2906              blt.b   loc_FFF21587  ; XREF OUT: 0xFFF21587:loc_FFF21587
  FFF21583  6601              mov.l   #0, r1
  FFF21585  2E0C              bra.b   loc_FFF21591  ; XREF OUT: 0xFFF21591:loc_FFF21591
loc_FFF21587:
  ; XREF IN: 0xFFF21581(Code_Near_Jump)
  FFF21587  6101              cmp     #0, r1
  FFF21589  10                beq.s   loc_FFF21591  ; XREF OUT: 0xFFF21591:loc_FFF21591
  FFF2158A  FF451F            and     r1, r15, r5
  FFF2158D  6105              cmp     #0, r5
  FFF2158F  20EC              beq.b   loc_FFF2157B  ; XREF OUT: 0xFFF2157B:loc_FFF2157B
loc_FFF21591:
  ; XREF IN: 0xFFF21585(Code_Near_Jump), 0xFFF21589(Code_Near_Jump)
  FFF21591  6102              cmp     #0, r2
  FFF21593  15                beq.s   loc_FFF21598  ; XREF OUT: 0xFFF21598:loc_FFF21598
  FFF21594  6132              cmp     #3, r2
  FFF21596  211C              bne.b   loc_FFF215B2  ; XREF OUT: 0xFFF215B2:loc_FFF215B2
loc_FFF21598:
  ; XREF IN: 0xFFF21593(Code_Near_Jump)
  FFF21598  EF64              mov.l   r6, r4
  FFF2159A  6102              cmp     #0, r2
  FFF2159C  1B                bne.s   loc_FFF2159F  ; XREF OUT: 0xFFF2159F:loc_FFF2159F
  FFF2159D  EF74              mov.l   r7, r4
loc_FFF2159F:
  ; XREF IN: 0xFFF2159C(Code_Near_Jump)
  FFF2159F  EF45              mov.l   r4, r5
  FFF215A1  6335              mul     #3, r5
  FFF215A3  FB3204B6F9FF      mov.l   #unk_FFF9B604, r3  ; XREF OUT: 0xFFF9B604:unk_FFF9B604
  FFF215A9  4B15              add     r1, r5
  FFF215AB  FEC534            movu.b  [r5, r3], r4
  FFF215AE  6104              cmp     #0, r4
  FFF215B0  20CB              beq.b   loc_FFF2157B  ; XREF OUT: 0xFFF2157B:loc_FFF2157B
loc_FFF215B2:
  ; XREF IN: 0xFFF21596(Code_Near_Jump)
  FFF215B2  39DAFE            bsr.w   sub_FFF2148C  ; XREF OUT: 0xFFF2148C:sub_FFF2148C
loc_FFF215B5:
  ; XREF IN: 0xFFF21551(Code_Near_Jump), 0xFFF21568(Code_Near_Jump)
  FFF215B5  6601              mov.l   #0, r1
  FFF215B7  3F6702            rtsd    #8, r6-r7
