; ============================================================================
; Function: sub_FFF4DB72
; Address:  0xFFF4DB72 - 0xFFF4DBB2 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37F83 (sub_FFF37F68) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF571E9 (sub_FFF571E9) [Code_Near_Call]
;   -> 0xFFF4D0F5 (sub_FFF4D0F5) [Code_Near_Call]
;   -> 0xFFF5720E (sub_FFF5720E) [Code_Near_Call]
;   -> 0xFFF5721B (sub_FFF5721B) [Code_Near_Call]
;   -> 0xFFF3EFC1 (sub_FFF3EFC1) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF4DAC9 (sub_FFF4DAC9) [Code_Near_Call]
; ============================================================================

sub_FFF4DB72:
  ; XREF IN: 0xFFF37F83(Code_Near_Call), 0xFFF4CC0C(Data_Offset)
  FFF4DB72  6E67              pushm   r6-r7
  FFF4DB74  5B16              movu.b  r1, r6
  FFF4DB76  05739600          bsr.a   sub_FFF571E9  ; XREF OUT: 0xFFF571E9:sub_FFF571E9
  FFF4DB7A  6607              mov.l   #0, r7
  FFF4DB7C  4761              cmp     r6, r1
  FFF4DB7E  201C              beq.b   loc_FFF4DB9A  ; XREF OUT: 0xFFF4DB9A:loc_FFF4DB9A
  FFF4DB80  6612              mov.l   #1, r2
  FFF4DB82  EF61              mov.l   r6, r1
  FFF4DB84  3971F5            bsr.w   sub_FFF4D0F5  ; XREF OUT: 0xFFF4D0F5:sub_FFF4D0F5
  FFF4DB87  7701FFFF00        cmp     #0FFFFh, r1
  FFF4DB8C  12                beq.s   loc_FFF4DB96  ; XREF OUT: 0xFFF4DB96:loc_FFF4DB96
  FFF4DB8D  05819600          bsr.a   sub_FFF5720E  ; XREF OUT: 0xFFF5720E:sub_FFF5720E
  FFF4DB91  058A9600          bsr.a   sub_FFF5721B  ; XREF OUT: 0xFFF5721B:sub_FFF5721B
  FFF4DB95  0D                bra.s   loc_FFF4DB9A  ; XREF OUT: 0xFFF4DB9A:loc_FFF4DB9A
loc_FFF4DB96:
  ; XREF IN: 0xFFF4DB8C(Code_Near_Jump)
  FFF4DB96  6617              mov.l   #1, r7
  FFF4DB98  2E15              bra.b   loc_FFF4DBAD  ; XREF OUT: 0xFFF4DBAD:loc_FFF4DBAD
loc_FFF4DB9A:
  ; XREF IN: 0xFFF4DB7E(Code_Near_Jump), 0xFFF4DB95(Code_Near_Jump)
  FFF4DB9A  052714FF          bsr.a   sub_FFF3EFC1  ; XREF OUT: 0xFFF3EFC1:sub_FFF3EFC1
  FFF4DB9E  05CD8601          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF4DBA2  05D11502          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF4DBA6  6622              mov.l   #2, r2
  FFF4DBA8  6611              mov.l   #1, r1
  FFF4DBAA  391FFF            bsr.w   sub_FFF4DAC9  ; XREF OUT: 0xFFF4DAC9:sub_FFF4DAC9
loc_FFF4DBAD:
  ; XREF IN: 0xFFF4DB98(Code_Near_Jump)
  FFF4DBAD  EF71              mov.l   r7, r1
  FFF4DBAF  3F6702            rtsd    #8, r6-r7
