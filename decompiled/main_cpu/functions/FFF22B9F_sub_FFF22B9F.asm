; ============================================================================
; Function: sub_FFF22B9F
; Address:  0xFFF22B9F - 0xFFF22BDD (size=62 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1ADA0 (sub_FFF1ADA0) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22B9F:
  ; XREF IN: 0xFFF7F37C(Data_Offset)
  FFF22B9F  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF22BA5  5A45B105          movu.b  5B1h[r4], r5
  FFF22BA9  6105              cmp     #0, r5
  FFF22BAB  2018              beq.b   loc_FFF22BC3  ; XREF OUT: 0xFFF22BC3:loc_FFF22BC3
  FFF22BAD  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF22BB3  5DF505            movu.w  0Ah[r15], r5
  FFF22BB6  754122            mov.l   #22h, r1 ; '"'
  FFF22BB9  755522            cmp     #22h, r5 ; '"'
  FFF22BBC  211A              bne.b   loc_FFF22BD6  ; XREF OUT: 0xFFF22BD6:loc_FFF22BD6
  FFF22BBE  754123            mov.l   #23h, r1 ; '#'
  FFF22BC1  2E15              bra.b   loc_FFF22BD6  ; XREF OUT: 0xFFF22BD6:loc_FFF22BD6
loc_FFF22BC3:
  ; XREF IN: 0xFFF22BAB(Code_Near_Jump)
  FFF22BC3  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF22BC9  5DF105            movu.w  0Ah[r15], r1
  FFF22BCC  6614              mov.l   #1, r4
  FFF22BCE  6623              mov.l   #2, r3
  FFF22BD0  6602              mov.l   #0, r2
  FFF22BD2  05CE81FF          bsr.a   sub_FFF1ADA0  ; XREF OUT: 0xFFF1ADA0:sub_FFF1ADA0
loc_FFF22BD6:
  ; XREF IN: 0xFFF22BBC(Code_Near_Jump), 0xFFF22BC1(Code_Near_Jump)
  FFF22BD6  05179501          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22BDA  6611              mov.l   #1, r1
  FFF22BDC  02                rts
