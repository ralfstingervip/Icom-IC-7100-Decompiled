; ============================================================================
; Function: sub_FFF4EB2B
; Address:  0xFFF4EB2B - 0xFFF4EB62 (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECDB (sub_FFF4EBC0) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF4DCB9 (sub_FFF4DCB9) [Code_Near_Call]
;   -> 0xFFF43BC1 (sub_FFF43BC1) [Code_Near_Call]
;   -> 0xFFF44E36 (sub_FFF44E36) [Code_Near_Call]
;   -> 0xFFF43BAE (sub_FFF43BAE) [Code_Near_Jump]
; ============================================================================

sub_FFF4EB2B:
  ; XREF IN: 0xFFF4ECDB(Code_Near_Call)
  FFF4EB2B  058EF1FF          bsr.a   sub_FFF4DCB9  ; XREF OUT: 0xFFF4DCB9:sub_FFF4DCB9
  FFF4EB2F  6101              cmp     #0, r1
  FFF4EB31  2027              beq.b   loc_FFF4EB58  ; XREF OUT: 0xFFF4EB58:loc_FFF4EB58
  FFF4EB33  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF4EB39  F457              btst    #7, [r5].b
  FFF4EB3B  201D              beq.b   loc_FFF4EB58  ; XREF OUT: 0xFFF4EB58:loc_FFF4EB58
  FFF4EB3D  FB4205E70000      mov.l   #byte_E705, r4  ; XREF OUT: 0x0000E705:byte_E705
  FFF4EB43  5845              movu.b  [r4], r5
  FFF4EB45  6105              cmp     #0, r5
  FFF4EB47  211A              bne.b   loc_FFF4EB61  ; XREF OUT: 0xFFF4EB61:loc_FFF4EB61
  FFF4EB49  F84401            mov.b   #1, [r4]
  FFF4EB4C  057550FF          bsr.a   sub_FFF43BC1  ; XREF OUT: 0xFFF43BC1:sub_FFF43BC1
  FFF4EB50  05E662FF          bsr.a   sub_FFF44E36  ; XREF OUT: 0xFFF44E36:sub_FFF44E36
  FFF4EB54  045A50FF          bra.a   sub_FFF43BAE  ; XREF OUT: 0xFFF43BAE:sub_FFF43BAE
loc_FFF4EB58:
  ; XREF IN: 0xFFF4EB31(Code_Near_Jump), 0xFFF4EB3B(Code_Near_Jump)
  FFF4EB58  FB4205E70000      mov.l   #byte_E705, r4  ; XREF OUT: 0x0000E705:byte_E705
  FFF4EB5E  F84400            mov.b   #0, [r4]
loc_FFF4EB61:
  ; XREF IN: 0xFFF4EB47(Code_Near_Jump)
  FFF4EB61  02                rts
