; ============================================================================
; Function: sub_FFF31C17
; Address:  0xFFF31C17 - 0xFFF31C77 (size=96 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F60C (sub_FFF2F4CF) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF32554 (sub_FFF32554) [Code_Near_Call]
;   -> 0xFFF326D1 (sub_FFF326D1) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; ============================================================================

sub_FFF31C17:
  ; XREF IN: 0xFFF2F60C(Code_Near_Call)
  FFF31C17  6E68              pushm   r6-r8
  FFF31C19  FB821E340000      mov.l   #byte_341E, r8  ; XREF OUT: 0x0000341E:byte_341E
  FFF31C1F  5C82              movu.w  [r8], r2
  FFF31C21  FB7217B20000      mov.l   #byte_B217, r7  ; XREF OUT: 0x0000B217:byte_B217
  FFF31C27  FB621C1DF8FF      mov.l   #unk_FFF81D1C, r6  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF31C2D  FDC525            shll    #5, r2, r5
  FFF31C30  EF71              mov.l   r7, r1
  FFF31C32  4B56              add     r5, r6
  FFF31C34  3983CA            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF31C37  B765              movu.b  1Ch[r6], r5
  FFF31C39  61E5              cmp     #0Eh, r5
  FFF31C3B  17                beq.s   loc_FFF31C42  ; XREF OUT: 0xFFF31C42:loc_FFF31C42
  FFF31C3C  61F5              cmp     #0Fh, r5
  FFF31C3E  200C              beq.b   loc_FFF31C4A  ; XREF OUT: 0xFFF31C4A:loc_FFF31C4A
  FFF31C40  2E11              bra.b   loc_FFF31C51  ; XREF OUT: 0xFFF31C51:loc_FFF31C51
loc_FFF31C42:
  ; XREF IN: 0xFFF31C3B(Code_Near_Jump)
  FFF31C42  5C82              movu.w  [r8], r2
  FFF31C44  EF71              mov.l   r7, r1
  FFF31C46  390E09            bsr.w   sub_FFF32554  ; XREF OUT: 0xFFF32554:sub_FFF32554
  FFF31C49  08                bra.s   loc_FFF31C51  ; XREF OUT: 0xFFF31C51:loc_FFF31C51
loc_FFF31C4A:
  ; XREF IN: 0xFFF31C3E(Code_Near_Jump)
  FFF31C4A  5C82              movu.w  [r8], r2
  FFF31C4C  EF71              mov.l   r7, r1
  FFF31C4E  39830A            bsr.w   sub_FFF326D1  ; XREF OUT: 0xFFF326D1:sub_FFF326D1
loc_FFF31C51:
  ; XREF IN: 0xFFF31C40(Code_Near_Jump), 0xFFF31C49(Code_Near_Jump)
  FFF31C51  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF31C57  5C54              movu.w  [r5], r4
  FFF31C59  717212            add     #12h, r7, r2
  FFF31C5C  6214              add     #1, r4
  FFF31C5E  847C              mov.b   r4, 11h[r7]
  FFF31C60  6601              mov.l   #0, r1
  FFF31C62  05BD33FF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF31C66  B4F5              movu.b  12h[r7], r5
  FFF31C68  6175              cmp     #7, r5
  FFF31C6A  17                beq.s   loc_FFF31C71  ; XREF OUT: 0xFFF31C71:loc_FFF31C71
  FFF31C6B  6185              cmp     #8, r5
  FFF31C6D  14                beq.s   loc_FFF31C71  ; XREF OUT: 0xFFF31C71:loc_FFF31C71
  FFF31C6E  6195              cmp     #9, r5
  FFF31C70  1C                bne.s   loc_FFF31C74  ; XREF OUT: 0xFFF31C74:loc_FFF31C74
loc_FFF31C71:
  ; XREF IN: 0xFFF31C6A(Code_Near_Jump), 0xFFF31C6D(Code_Near_Jump)
  FFF31C71  3CF100            mov.b   #0, 11h[r7]
loc_FFF31C74:
  ; XREF IN: 0xFFF31C70(Code_Near_Jump)
  FFF31C74  3F6803            rtsd    #0Ch, r6-r8
