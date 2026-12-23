; ============================================================================
; Function: isr_vec_068
; Address:  0xFFF1D3D3 - 0xFFF1D403 (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00110 (non-func) [Code_Near_Jump]
; ============================================================================

isr_vec_068:
  ; XREF IN: 0xFFF00110(Code_Near_Jump)
  FFF1D3D3  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF1D3D8  FB5E11C008        mov.l   #byte_8C011, r5  ; XREF OUT: 0x0008C011:byte_8C011
  FFF1D3DD  F2480453          bclr    #0, 5304h[r4].b
  FFF1D3E1  F24C0802          bclr    #4, 208h[r4].b
  FFF1D3E5  F15F20            bclr    #7, 20h[r5].b
  FFF1D3E8  F057              bset    #7, [r5].b
  FFF1D3EA  FA44895202        mov.b   #2, 5289h[r4]
  FFF1D3EF  FA491408FFA5      mov.w   #-5A01h, 1028h[r4]
  FFF1D3F5  FA491408FE5A      mov.w   #5AFEh, 1028h[r4]
  FFF1D3FB  FA4915085F5A      mov.w   #5A5Fh, 102Ah[r4]
loc_FFF1D401:
  ; XREF IN: 0xFFF1D401(Code_Near_Jump)
  FFF1D401  2E00              bra.b   loc_FFF1D401  ; XREF OUT: 0xFFF1D401:loc_FFF1D401
