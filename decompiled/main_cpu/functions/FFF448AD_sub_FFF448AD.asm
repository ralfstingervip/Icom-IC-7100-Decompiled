; ============================================================================
; Function: sub_FFF448AD
; Address:  0xFFF448AD - 0xFFF448F9 (size=76 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF44779 (sub_FFF4475F) [Code_Near_Call]
;   <- 0xFFF44795 (sub_FFF44785) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF448AD:
  ; XREF IN: 0xFFF44779(Code_Near_Call), 0xFFF44795(Code_Near_Jump)
  FFF448AD  FB32C0DB0000      mov.l   #byte_DBC0, r3  ; XREF OUT: 0x0000DBC0:byte_DBC0
  FFF448B3  5835              movu.b  [r3], r5
  FFF448B5  6105              cmp     #0, r5
  FFF448B7  210E              bne.b   loc_FFF448C5  ; XREF OUT: 0xFFF448C5:loc_FFF448C5
  FFF448B9  FB42C1DB0000      mov.l   #byte_DBC1, r4  ; XREF OUT: 0x0000DBC1:byte_DBC1
  FFF448BF  5845              movu.b  [r4], r5
  FFF448C1  6105              cmp     #0, r5
  FFF448C3  2012              beq.b   loc_FFF448D5  ; XREF OUT: 0xFFF448D5:loc_FFF448D5
loc_FFF448C5:
  ; XREF IN: 0xFFF448B7(Code_Near_Jump)
  FFF448C5  6605              mov.l   #0, r5
  FFF448C7  FB42C1DB0000      mov.l   #byte_DBC1, r4  ; XREF OUT: 0x0000DBC1:byte_DBC1
  FFF448CD  C335              mov.b   r5, [r3]
  FFF448CF  C345              mov.b   r5, [r4]
  FFF448D1  05379500          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF448D5:
  ; XREF IN: 0xFFF448C3(Code_Near_Jump)
  FFF448D5  FB42C2DB0000      mov.l   #byte_DBC2, r4  ; XREF OUT: 0x0000DBC2:byte_DBC2
  FFF448DB  5845              movu.b  [r4], r5
  FFF448DD  FB12C3DB0000      mov.l   #byte_DBC3, r1  ; XREF OUT: 0x0000DBC3:byte_DBC3
  FFF448E3  75251F            and     #1Fh, r5
  FFF448E6  C345              mov.b   r5, [r4]
  FFF448E8  6683              mov.l   #8, r3
  FFF448EA  754220            mov.l   #20h, r2 ; ' '
  FFF448ED  7F88              sstr.b
  FFF448EF  FB42CBDB0000      mov.l   #byte_DBCB, r4  ; XREF OUT: 0x0000DBCB:byte_DBCB
  FFF448F5  F844FF            mov.b   #-1, [r4]
  FFF448F8  02                rts
