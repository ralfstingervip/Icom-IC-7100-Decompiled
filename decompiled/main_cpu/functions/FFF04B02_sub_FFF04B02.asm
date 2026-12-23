; ============================================================================
; Function: sub_FFF04B02
; Address:  0xFFF04B02 - 0xFFF04B23 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF12D3D (sub_FFF1268F) [Code_Near_Call]
; ============================================================================

sub_FFF04B02:
  ; XREF IN: 0xFFF12D3D(Code_Near_Call)
  FFF04B02  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF04B08  B8C5              movu.w  4[r4], r5
  FFF04B0A  7155A8            add     #-58h, r5, r5; switch 21 cases
  FFF04B0D  755514            cmp     #14h, r5
  FFF04B10  2410              bgtu.b  def_FFF04B1B; jumptable FFF04B1B default case, cases 96,97,103  ; XREF OUT: 0xFFF04B20:def_FFF04B1B
  FFF04B12  FBE226FCF9FF      mov.l   #jpt_FFF04B1B, r14  ; XREF OUT: 0xFFF9FC26:jpt_FFF04B1B
  FFF04B18  FE45EE            mov.b   [r5, r14], r14
  FFF04B1B  7F4E              bra.l   r14; switch jump  ; XREF OUT: 0xFFF04B1D:loc_FFF04B1D, 0xFFF04B20:def_FFF04B1B
loc_FFF04B1D:
  ; XREF IN: 0xFFF04B1B(Code_Near_Jump), 0xFFF9FC26(Data_Offset)
  FFF04B1D  6611              mov.l   #1, r1; jumptable FFF04B1B cases 88-95,98-102,104-108
  FFF04B1F  02                rts
def_FFF04B1B:
  ; XREF IN: 0xFFF04B10(Code_Near_Jump), 0xFFF04B1B(Code_Near_Jump), 0xFFF9FC26(Data_Offset)
  FFF04B20  6601              mov.l   #0, r1; jumptable FFF04B1B default case, cases 96,97,103
  FFF04B22  02                rts
