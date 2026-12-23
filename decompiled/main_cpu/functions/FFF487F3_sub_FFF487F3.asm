; ============================================================================
; Function: sub_FFF487F3
; Address:  0xFFF487F3 - 0xFFF4881A (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF46196 (sub_FFF46159) [Code_Near_Call]
; ============================================================================

sub_FFF487F3:
  ; XREF IN: 0xFFF46196(Code_Near_Call)
  FFF487F3  FB3227DD0000      mov.l   #byte_DD27, r3  ; XREF OUT: 0x0000DD27:byte_DD27
  FFF487F9  5835              movu.b  [r3], r5
  FFF487FB  6115              cmp     #1, r5
  FFF487FD  211C              bne.b   loc_FFF48819  ; XREF OUT: 0xFFF48819:loc_FFF48819
  FFF487FF  FB52D8E90000      mov.l   #byte_E9D8, r5  ; XREF OUT: 0x0000E9D8:byte_E9D8
  FFF48805  5855              movu.b  [r5], r5
  FFF48807  61F5              cmp     #0Fh, r5
  FFF48809  2910              blt.b   loc_FFF48819  ; XREF OUT: 0xFFF48819:loc_FFF48819
  FFF4880B  6605              mov.l   #0, r5
  FFF4880D  FB42D5E90000      mov.l   #byte_E9D5, r4  ; XREF OUT: 0x0000E9D5:byte_E9D5
  FFF48813  803D              mov.b   r5, 1[r3]
  FFF48815  C345              mov.b   r5, [r4]
  FFF48817  C335              mov.b   r5, [r3]
loc_FFF48819:
  ; XREF IN: 0xFFF487FD(Code_Near_Jump), 0xFFF48809(Code_Near_Jump)
  FFF48819  02                rts
