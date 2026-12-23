; ============================================================================
; Function: sub_FFF3CEFD
; Address:  0xFFF3CEFD - 0xFFF3CF18 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28CEF (sub_FFF28C7C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF3CEFD:
  ; XREF IN: 0xFFF28CEF(Code_Near_Call)
  FFF3CEFD  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3CF03  F457              btst    #7, [r5].b
  FFF3CF05  2012              beq.b   loc_FFF3CF17  ; XREF OUT: 0xFFF3CF17:loc_FFF3CF17
  FFF3CF07  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3CF0D  B94D              movu.w  0Ah[r4], r5
  FFF3CF0F  755520            cmp     #20h, r5 ; ' '
  FFF3CF12  1D                bne.s   loc_FFF3CF17  ; XREF OUT: 0xFFF3CF17:loc_FFF3CF17
  FFF3CF13  045CF0FF          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3CF17:
  ; XREF IN: 0xFFF3CF05(Code_Near_Jump), 0xFFF3CF12(Code_Near_Jump)
  FFF3CF17  02                rts
