; ============================================================================
; Function: sub_FFF3B9AE
; Address:  0xFFF3B9AE - 0xFFF3B9B4 (size=24 bytes, chunks=2)
; Callers (5):
;   <- 0xFFF3B9B6 (sub_FFF3B9B4) [Code_Near_Jump]
;   <- 0xFFF3B9BC (sub_FFF3B9BA) [Code_Near_Jump]
;   <- 0xFFF3B9C2 (sub_FFF3B9C0) [Code_Near_Jump]
;   <- 0xFFF3B9C8 (sub_FFF3B9C6) [Code_Near_Jump]
;   <- 0xFFF3B9CE (sub_FFF3B9CC) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF51DE2 (sub_FFF51DE2) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF3B9AE..0xFFF3B9B4 ---
sub_FFF3B9AE:
  ; XREF IN: 0xFFF86C40(Data_Offset)
  FFF3B9AE  6651              mov.l   #5, r1
  FFF3B9B0  04605901          bra.a   loc_FFF51310  ; XREF OUT: 0xFFF51310:loc_FFF51310
; --- Chunk 0xFFF51310..0xFFF51322 ---
loc_FFF51310:
  ; XREF IN: 0xFFF3B9B0(Code_Near_Jump), 0xFFF3B9B6(Code_Near_Jump), 0xFFF3B9BC(Code_Near_Jump), 0xFFF3B9C2(Code_Near_Jump), 0xFFF3B9C8(Code_Near_Jump), 0xFFF3B9CE(Code_Near_Jump)
  FFF51310  FB52C40C0000      mov.l   #byte_CC4, r5  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51316  C751EC            mov.b   r1, 0ECh[r5]
  FFF51319  39C90A            bsr.w   sub_FFF51DE2  ; XREF OUT: 0xFFF51DE2:sub_FFF51DE2
  FFF5131C  6601              mov.l   #0, r1
  FFF5131E  043B74FD          bra.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
