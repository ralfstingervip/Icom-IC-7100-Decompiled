; ============================================================================
; Function: sub_FFF22362
; Address:  0xFFF22362 - 0xFFF2237E (size=28 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF35B54 (sub_FFF35B54) [Code_Near_Call]
; ============================================================================

sub_FFF22362:
  ; XREF IN: 0xFFF2234B(Data_Offset)
  FFF22362  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF22368  F457              btst    #7, [r5].b
  FFF2236A  2111              bne.b   loc_FFF2237B  ; XREF OUT: 0xFFF2237B:loc_FFF2237B
  FFF2236C  05C8C501          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF22370  05A2C601          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF22374  05E03701          bsr.a   sub_FFF35B54  ; XREF OUT: 0xFFF35B54:sub_FFF35B54
  FFF22378  6631              mov.l   #3, r1
  FFF2237A  02                rts
loc_FFF2237B:
  ; XREF IN: 0xFFF2236A(Code_Near_Jump)
  FFF2237B  6621              mov.l   #2, r1
  FFF2237D  02                rts
