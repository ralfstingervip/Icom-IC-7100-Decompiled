; ============================================================================
; Function: sub_FFF4ED9B
; Address:  0xFFF4ED9B - 0xFFF4EDBF (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECCB (sub_FFF4EBC0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF453C8 (sub_FFF453C8) [Code_Near_Call]
; ============================================================================

sub_FFF4ED9B:
  ; XREF IN: 0xFFF4ECCB(Code_Near_Call)
  FFF4ED9B  FB42E5E60000      mov.l   #byte_E6E5, r4  ; XREF OUT: 0x0000E6E5:byte_E6E5
  FFF4EDA1  F447              btst    #7, [r4].b
  FFF4EDA3  201B              beq.b   loc_FFF4EDBE  ; XREF OUT: 0xFFF4EDBE:loc_FFF4EDBE
  FFF4EDA5  FB52E0E90000      mov.l   #byte_E9E0, r5  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF4EDAB  6601              mov.l   #0, r1
  FFF4EDAD  F454              btst    #4, [r5].b
  FFF4EDAF  13                beq.s   loc_FFF4EDB2  ; XREF OUT: 0xFFF4EDB2:loc_FFF4EDB2
  FFF4EDB0  6621              mov.l   #2, r1
loc_FFF4EDB2:
  ; XREF IN: 0xFFF4EDAF(Code_Near_Jump)
  FFF4EDB2  051666FF          bsr.a   sub_FFF453C8  ; XREF OUT: 0xFFF453C8:sub_FFF453C8
  FFF4EDB6  FB42E5E60000      mov.l   #byte_E6E5, r4  ; XREF OUT: 0x0000E6E5:byte_E6E5
  FFF4EDBC  F04F              bclr    #7, [r4].b
loc_FFF4EDBE:
  ; XREF IN: 0xFFF4EDA3(Code_Near_Jump)
  FFF4EDBE  02                rts
