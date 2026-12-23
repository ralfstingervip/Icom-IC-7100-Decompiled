; ============================================================================
; Function: sub_FFF20A88
; Address:  0xFFF20A88 - 0xFFF20AC2 (size=58 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF20A88:
  ; XREF IN: 0xFFF7F3A4(Data_Offset)
  FFF20A88  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF20A8E  F457              btst    #7, [r5].b
  FFF20A90  2011              beq.b   loc_FFF20AA1  ; XREF OUT: 0xFFF20AA1:loc_FFF20AA1
  FFF20A92  FB22C20AF2FF      mov.l   #sub_FFF20AC2, r2  ; XREF OUT: 0xFFF20AC2:sub_FFF20AC2
  FFF20A98  EF21              mov.l   r2, r1
  FFF20A9A  6604              mov.l   #0, r4
  FFF20A9C  754325            mov.l   #25h, r3 ; '%'
  FFF20A9F  2E1D              bra.b   loc_FFF20ABC  ; XREF OUT: 0xFFF20ABC:loc_FFF20ABC
loc_FFF20AA1:
  ; XREF IN: 0xFFF20A90(Code_Near_Jump)
  FFF20AA1  FB22CB0AF2FF      mov.l   #sub_FFF20ACB, r2  ; XREF OUT: 0xFFF20ACB:sub_FFF20ACB
  FFF20AA7  FB12C20AF2FF      mov.l   #sub_FFF20AC2, r1  ; XREF OUT: 0xFFF20AC2:sub_FFF20AC2
  FFF20AAD  F5574A            btst    #7, 4Ah[r5].b
  FFF20AB0  17                beq.s   loc_FFF20AB7  ; XREF OUT: 0xFFF20AB7:loc_FFF20AB7
  FFF20AB1  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
loc_FFF20AB7:
  ; XREF IN: 0xFFF20AB0(Code_Near_Jump)
  FFF20AB7  6604              mov.l   #0, r4
  FFF20AB9  7543C8            mov.l   #-38h, r3
loc_FFF20ABC:
  ; XREF IN: 0xFFF20A9F(Code_Near_Jump)
  FFF20ABC  3994E1            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF20ABF  6611              mov.l   #1, r1
  FFF20AC1  02                rts
