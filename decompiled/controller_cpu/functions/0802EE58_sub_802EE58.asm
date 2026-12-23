; ============================================================================
; Function: sub_802EE58
; Address:  0x0802EE58 - 0x0802EE8A (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0x08058B34 (sub_80587A8) [Code_Near_Call]
; Callees (1):
;   -> 0x08004596 (sub_8004596) [Code_Near_Jump]
; ============================================================================

sub_802EE58:
  ; XREF IN: 0x08058B34(Code_Near_Call)
  0802EE58  DFF8882D          LDR.W   R2, =unk_20001044  ; XREF OUT: 0x0802FBE4:off_802FBE4, 0x20001044:unk_20001044
  0802EE5C  92F8B220          LDRB.W  R2, [R2,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  0802EE60  C2F34102          UBFX.W  R2, R2, #1, #2
  0802EE64  012A              CMP     R2, #1
  0802EE66  06D1              BNE     loc_802EE76  ; XREF OUT: 0x0802EE76:loc_802EE76
  0802EE68  0023              MOVS    R3, #0
  0802EE6A  0A46              MOV     R2, R1
  0802EE6C  0146              MOV     R1, R0
  0802EE6E  0FF22C00          ADR.W   R0, unk_802EE9C  ; XREF OUT: 0x0802EE9C:unk_802EE9C
  0802EE72  D5F790BB          B.W     sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_802EE76:
  ; XREF IN: 0x0802EE66(Code_Near_Jump)
  0802EE76  022A              CMP     R2, #2
  0802EE78  06D1              BNE     locret_802EE88  ; XREF OUT: 0x0802EE88:locret_802EE88
  0802EE7A  0023              MOVS    R3, #0
  0802EE7C  0A46              MOV     R2, R1
  0802EE7E  0146              MOV     R1, R0
  0802EE80  0FF22000          ADR.W   R0, unk_802EEA4  ; XREF OUT: 0x0802EEA4:unk_802EEA4
  0802EE84  D5F787BB          B.W     sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
locret_802EE88:
  ; XREF IN: 0x0802EE78(Code_Near_Jump)
  0802EE88  7047              BX      LR
