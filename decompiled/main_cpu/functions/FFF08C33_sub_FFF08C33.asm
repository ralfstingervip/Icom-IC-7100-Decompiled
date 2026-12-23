; ============================================================================
; Function: sub_FFF08C33
; Address:  0xFFF08C33 - 0xFFF08C88 (size=85 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF082E7 (sub_FFF082E7) [Code_Near_Call]
; ============================================================================

sub_FFF08C33:
  ; XREF IN: 0xFFF7DB34(Data_Offset)
  FFF08C33  6E67              pushm   r6-r7
  FFF08C35  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF08C3B  B251              movu.b  8[r5], r1
  FFF08C3D  6626              mov.l   #2, r6
  FFF08C3F  64F1              and     #0Fh, r1
  FFF08C41  05385800          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF08C45  EF17              mov.l   r1, r7
  FFF08C47  6141              cmp     #4, r1
  FFF08C49  203A              beq.b   loc_FFF08C83  ; XREF OUT: 0xFFF08C83:loc_FFF08C83
  FFF08C4B  6161              cmp     #6, r1
  FFF08C4D  2036              beq.b   loc_FFF08C83  ; XREF OUT: 0xFFF08C83:loc_FFF08C83
  FFF08C4F  6151              cmp     #5, r1
  FFF08C51  2032              beq.b   loc_FFF08C83  ; XREF OUT: 0xFFF08C83:loc_FFF08C83
  FFF08C53  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF08C59  B0D9              movu.b  3[r5], r1
  FFF08C5B  398CF6            bsr.w   sub_FFF082E7  ; XREF OUT: 0xFFF082E7:sub_FFF082E7
  FFF08C5E  61D1              cmp     #0Dh, r1
  FFF08C60  2A23              bgt.b   loc_FFF08C83  ; XREF OUT: 0xFFF08C83:loc_FFF08C83
  FFF08C62  EF75              mov.l   r7, r5
  FFF08C64  6335              mul     #3, r5
  FFF08C66  FB22FFD50000      mov.l   #byte_D5FF, r2  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF08C6C  4825              add     [r2], r5
  FFF08C6E  FB427EC10000      mov.l   #byte_C17E, r4  ; XREF OUT: 0x0000C17E:byte_C17E
  FFF08C74  FE0541            mov.b   r1, [r5, r4]
  FFF08C77  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF08C7D  F056              bset    #6, [r5].b
  FFF08C7F  F054              bset    #4, [r5].b
  FFF08C81  6606              mov.l   #0, r6
loc_FFF08C83:
  ; XREF IN: 0xFFF08C49(Code_Near_Jump), 0xFFF08C4D(Code_Near_Jump), 0xFFF08C51(Code_Near_Jump), 0xFFF08C60(Code_Near_Jump)
  FFF08C83  EF61              mov.l   r6, r1
  FFF08C85  3F6702            rtsd    #8, r6-r7
