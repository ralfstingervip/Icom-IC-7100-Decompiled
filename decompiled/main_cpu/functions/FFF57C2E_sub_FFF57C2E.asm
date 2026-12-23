; ============================================================================
; Function: sub_FFF57C2E
; Address:  0xFFF57C2E - 0xFFF57C58 (size=42 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF57C2E:
  FFF57C2E  6E67              pushm   r6-r7
  FFF57C30  5B16              movu.b  r1, r6
  FFF57C32  6607              mov.l   #0, r7
  FFF57C34  05C3E0FD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF57C38  6156              cmp     #5, r6
  FFF57C3A  2815              bge.b   loc_FFF57C4F  ; XREF OUT: 0xFFF57C4F:loc_FFF57C4F
  FFF57C3C  FB421CF70000      mov.l   #byte_F71C, r4  ; XREF OUT: 0x0000F71C:byte_F71C
  FFF57C42  4B64              add     r6, r4
  FFF57C44  5845              movu.b  [r4], r5
  FFF57C46  6105              cmp     #0, r5
  FFF57C48  1F                bne.s   loc_FFF57C4F  ; XREF OUT: 0xFFF57C4F:loc_FFF57C4F
  FFF57C49  6215              add     #1, r5
  FFF57C4B  C345              mov.b   r5, [r4]
  FFF57C4D  6617              mov.l   #1, r7
loc_FFF57C4F:
  ; XREF IN: 0xFFF57C3A(Code_Near_Jump), 0xFFF57C48(Code_Near_Jump)
  FFF57C4F  05C5E0FD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF57C53  EF71              mov.l   r7, r1
  FFF57C55  3F6702            rtsd    #8, r6-r7
