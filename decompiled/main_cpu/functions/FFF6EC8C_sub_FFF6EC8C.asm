; ============================================================================
; Function: sub_FFF6EC8C
; Address:  0xFFF6EC8C - 0xFFF6ED05 (size=121 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64DBD (sub_FFF64D38) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6F152 (sub_FFF6F152) [Code_Near_Call]
;   -> 0xFFF35094 (sub_FFF35094) [Code_Near_Call]
; ============================================================================

sub_FFF6EC8C:
  ; XREF IN: 0xFFF64DBD(Code_Near_Call)
  FFF6EC8C  6605              mov.l   #0, r5
  FFF6EC8E  FB4285270100      mov.l   #byte_12785, r4  ; XREF OUT: 0x00012785:byte_12785
  FFF6EC94  C345              mov.b   r5, [r4]
  FFF6EC96  FB4286270100      mov.l   #byte_12786, r4  ; XREF OUT: 0x00012786:byte_12786
  FFF6EC9C  C345              mov.b   r5, [r4]
  FFF6EC9E  FB42E0270000      mov.l   #byte_27E0, r4  ; XREF OUT: 0x000027E0:byte_27E0
  FFF6ECA4  F9490200FF        mov.w   #-100h, 4[r4]
  FFF6ECA9  E345              mov.l   r5, [r4]
  FFF6ECAB  FB4284270100      mov.l   #byte_12784, r4  ; XREF OUT: 0x00012784:byte_12784
  FFF6ECB1  C345              mov.b   r5, [r4]
  FFF6ECB3  399F04            bsr.w   sub_FFF6F152  ; XREF OUT: 0xFFF6F152:sub_FFF6F152
  FFF6ECB6  05DE63FC          bsr.a   sub_FFF35094  ; XREF OUT: 0xFFF35094:sub_FFF35094
  FFF6ECBA  6605              mov.l   #0, r5
  FFF6ECBC  FB4293270100      mov.l   #byte_12793, r4  ; XREF OUT: 0x00012793:byte_12793
  FFF6ECC2  C345              mov.b   r5, [r4]
  FFF6ECC4  FB4294270100      mov.l   #byte_12794, r4  ; XREF OUT: 0x00012794:byte_12794
  FFF6ECCA  C345              mov.b   r5, [r4]
  FFF6ECCC  FB428F270100      mov.l   #byte_1278F, r4  ; XREF OUT: 0x0001278F:byte_1278F
  FFF6ECD2  C345              mov.b   r5, [r4]
  FFF6ECD4  FB4290270100      mov.l   #byte_12790, r4  ; XREF OUT: 0x00012790:byte_12790
  FFF6ECDA  C345              mov.b   r5, [r4]
  FFF6ECDC  FB4291270100      mov.l   #byte_12791, r4  ; XREF OUT: 0x00012791:byte_12791
  FFF6ECE2  C345              mov.b   r5, [r4]
  FFF6ECE4  FB4292270100      mov.l   #byte_12792, r4  ; XREF OUT: 0x00012792:byte_12792
  FFF6ECEA  C345              mov.b   r5, [r4]
  FFF6ECEC  FB4283270100      mov.l   #byte_12783, r4  ; XREF OUT: 0x00012783:byte_12783
  FFF6ECF2  C345              mov.b   r5, [r4]
  FFF6ECF4  FB428E270100      mov.l   #byte_1278E, r4  ; XREF OUT: 0x0001278E:byte_1278E
  FFF6ECFA  C345              mov.b   r5, [r4]
  FFF6ECFC  FB4295270100      mov.l   #byte_12795, r4  ; XREF OUT: 0x00012795:byte_12795
  FFF6ED02  C345              mov.b   r5, [r4]
  FFF6ED04  02                rts
