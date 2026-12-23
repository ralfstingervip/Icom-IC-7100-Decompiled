; ============================================================================
; Function: sub_FFF2B47F
; Address:  0xFFF2B47F - 0xFFF2B535 (size=182 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2B7A8 (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2B7DA (sub_FFF2B7B5) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF3E8B4 (sub_FFF3E8B4) [Code_Near_Call]
;   -> 0xFFF29BAE (sub_FFF29BAE) [Code_Near_Call]
; ============================================================================

sub_FFF2B47F:
  ; XREF IN: 0xFFF2B7A8(Code_Near_Call), 0xFFF2B7DA(Code_Near_Call)
  FFF2B47F  6E67              pushm   r6-r7
  FFF2B481  5815              movu.b  [r1], r5
  FFF2B483  7547FF            mov.l   #-1, r7
  FFF2B486  6125              cmp     #2, r5
  FFF2B488  11                beq.s   loc_FFF2B491  ; XREF OUT: 0xFFF2B491:loc_FFF2B491
  FFF2B489  6115              cmp     #1, r5
  FFF2B48B  3A8A00            beq.w   loc_FFF2B515  ; XREF OUT: 0xFFF2B515:loc_FFF2B515
  FFF2B48E  38A200            bra.w   loc_FFF2B530  ; XREF OUT: 0xFFF2B530:loc_FFF2B530
loc_FFF2B491:
  ; XREF IN: 0xFFF2B488(Code_Near_Jump)
  FFF2B491  6211              add     #1, r1
  FFF2B493  5C16              movu.w  [r1], r6
  FFF2B495  755679            cmp     #79h, r6 ; 'y'
  FFF2B498  210F              bne.b   loc_FFF2B4A7  ; XREF OUT: 0xFFF2B4A7:loc_FFF2B4A7
  FFF2B49A  398709            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2B49D  6607              mov.l   #0, r7
  FFF2B49F  6101              cmp     #0, r1
  FFF2B4A1  3A8D00            beq.w   loc_FFF2B52E  ; XREF OUT: 0xFFF2B52E:loc_FFF2B52E
  FFF2B4A4  388C00            bra.w   loc_FFF2B530  ; XREF OUT: 0xFFF2B530:loc_FFF2B530
loc_FFF2B4A7:
  ; XREF IN: 0xFFF2B498(Code_Near_Jump)
  FFF2B4A7  7556E1            cmp     #-1Fh, r6
  FFF2B4AA  2917              blt.b   loc_FFF2B4C1  ; XREF OUT: 0xFFF2B4C1:loc_FFF2B4C1
  FFF2B4AC  7556F2            cmp     #-0Eh, r6
  FFF2B4AF  2A12              bgt.b   loc_FFF2B4C1  ; XREF OUT: 0xFFF2B4C1:loc_FFF2B4C1
  FFF2B4B1  05033401          bsr.a   sub_FFF3E8B4  ; XREF OUT: 0xFFF3E8B4:sub_FFF3E8B4
  FFF2B4B5  72651FFF          add     #-0E1h, r6, r5
  FFF2B4B9  6607              mov.l   #0, r7
  FFF2B4BB  4715              cmp     r1, r5
  FFF2B4BD  2171              bne.b   loc_FFF2B52E  ; XREF OUT: 0xFFF2B52E:loc_FFF2B52E
  FFF2B4BF  2E71              bra.b   loc_FFF2B530  ; XREF OUT: 0xFFF2B530:loc_FFF2B530
loc_FFF2B4C1:
  ; XREF IN: 0xFFF2B4AA(Code_Near_Jump), 0xFFF2B4AF(Code_Near_Jump)
  FFF2B4C1  6186              cmp     #8, r6
  FFF2B4C3  2110              bne.b   loc_FFF2B4D3  ; XREF OUT: 0xFFF2B4D3:loc_FFF2B4D3
  FFF2B4C5  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF2B4CB  6607              mov.l   #0, r7
  FFF2B4CD  F457              btst    #7, [r5].b
  FFF2B4CF  205F              beq.b   loc_FFF2B52E  ; XREF OUT: 0xFFF2B52E:loc_FFF2B52E
  FFF2B4D1  2E5F              bra.b   loc_FFF2B530  ; XREF OUT: 0xFFF2B530:loc_FFF2B530
loc_FFF2B4D3:
  ; XREF IN: 0xFFF2B4C3(Code_Near_Jump)
  FFF2B4D3  6196              cmp     #9, r6
  FFF2B4D5  210E              bne.b   loc_FFF2B4E3  ; XREF OUT: 0xFFF2B4E3:loc_FFF2B4E3
  FFF2B4D7  05D7E6FF          bsr.a   sub_FFF29BAE  ; XREF OUT: 0xFFF29BAE:sub_FFF29BAE
  FFF2B4DB  6607              mov.l   #0, r7
  FFF2B4DD  6101              cmp     #0, r1
  FFF2B4DF  204F              beq.b   loc_FFF2B52E  ; XREF OUT: 0xFFF2B52E:loc_FFF2B52E
  FFF2B4E1  2E4F              bra.b   loc_FFF2B530  ; XREF OUT: 0xFFF2B530:loc_FFF2B530
loc_FFF2B4E3:
  ; XREF IN: 0xFFF2B4D5(Code_Near_Jump)
  FFF2B4E3  755611            cmp     #11h, r6
  FFF2B4E6  2116              bne.b   loc_FFF2B4FC  ; XREF OUT: 0xFFF2B4FC:loc_FFF2B4FC
  FFF2B4E8  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF2B4EE  6607              mov.l   #0, r7
  FFF2B4F0  F55002            btst    #0, 2[r5].b
  FFF2B4F3  203B              beq.b   loc_FFF2B52E  ; XREF OUT: 0xFFF2B52E:loc_FFF2B52E
  FFF2B4F5  F55703            btst    #7, 3[r5].b
  FFF2B4F8  2136              bne.b   loc_FFF2B52E  ; XREF OUT: 0xFFF2B52E:loc_FFF2B52E
  FFF2B4FA  2E36              bra.b   loc_FFF2B530  ; XREF OUT: 0xFFF2B530:loc_FFF2B530
loc_FFF2B4FC:
  ; XREF IN: 0xFFF2B4E6(Code_Near_Jump)
  FFF2B4FC  755612            cmp     #12h, r6
  FFF2B4FF  2131              bne.b   loc_FFF2B530  ; XREF OUT: 0xFFF2B530:loc_FFF2B530
  FFF2B501  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF2B507  6607              mov.l   #0, r7
  FFF2B509  F55002            btst    #0, 2[r5].b
  FFF2B50C  2022              beq.b   loc_FFF2B52E  ; XREF OUT: 0xFFF2B52E:loc_FFF2B52E
  FFF2B50E  F55703            btst    #7, 3[r5].b
  FFF2B511  201D              beq.b   loc_FFF2B52E  ; XREF OUT: 0xFFF2B52E:loc_FFF2B52E
  FFF2B513  2E1D              bra.b   loc_FFF2B530  ; XREF OUT: 0xFFF2B530:loc_FFF2B530
loc_FFF2B515:
  ; XREF IN: 0xFFF2B48B(Code_Near_Jump)
  FFF2B515  6211              add     #1, r1
  FFF2B517  5C15              movu.w  [r1], r5
  FFF2B519  75556C            cmp     #6Ch, r5 ; 'l'
  FFF2B51C  2114              bne.b   loc_FFF2B530  ; XREF OUT: 0xFFF2B530:loc_FFF2B530
  FFF2B51E  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2B524  B14D              movu.b  5[r4], r5
  FFF2B526  6607              mov.l   #0, r7
  FFF2B528  6105              cmp     #0, r5
  FFF2B52A  14                beq.s   loc_FFF2B52E  ; XREF OUT: 0xFFF2B52E:loc_FFF2B52E
  FFF2B52B  6115              cmp     #1, r5
  FFF2B52D  1B                bne.s   loc_FFF2B530  ; XREF OUT: 0xFFF2B530:loc_FFF2B530
loc_FFF2B52E:
  ; XREF IN: 0xFFF2B4A1(Code_Near_Jump), 0xFFF2B4BD(Code_Near_Jump), 0xFFF2B4CF(Code_Near_Jump), 0xFFF2B4DF(Code_Near_Jump), 0xFFF2B4F3(Code_Near_Jump), 0xFFF2B4F8(Code_Near_Jump), 0xFFF2B50C(Code_Near_Jump), 0xFFF2B511(Code_Near_Jump), ... (+1)
  FFF2B52E  6617              mov.l   #1, r7
loc_FFF2B530:
  ; XREF IN: 0xFFF2B48E(Code_Near_Jump), 0xFFF2B4A4(Code_Near_Jump), 0xFFF2B4BF(Code_Near_Jump), 0xFFF2B4D1(Code_Near_Jump), 0xFFF2B4E1(Code_Near_Jump), 0xFFF2B4FA(Code_Near_Jump), 0xFFF2B4FF(Code_Near_Jump), 0xFFF2B513(Code_Near_Jump), ... (+2)
  FFF2B530  EF71              mov.l   r7, r1
  FFF2B532  3F6702            rtsd    #8, r6-r7
