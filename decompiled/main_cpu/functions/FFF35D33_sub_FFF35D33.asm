; ============================================================================
; Function: sub_FFF35D33
; Address:  0xFFF35D33 - 0xFFF35D55 (size=34 bytes, chunks=1)
; ============================================================================

sub_FFF35D33:
  FFF35D33  7FB8              clrpsw  i
loc_FFF35D35:
  ; XREF IN: 0xFFF35D3A(Code_Near_Jump)
  FFF35D35  FD6A05            mvfc    psw, r5
  FFF35D38  7D05              btst    #10h, r5
  FFF35D3A  21FB              bne.b   loc_FFF35D35  ; XREF OUT: 0xFFF35D35:loc_FFF35D35
  FFF35D3C  FB4E708108        mov.l   #byte_88170, r4  ; XREF OUT: 0x00088170:byte_88170
  FFF35D41  F049              bclr    #1, [r4].b
  FFF35D43  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF35D48  3DC300            mov.w   #0, 26h[r4]
  FFF35D4B  F15891            bclr    #0, 91h[r5].b
  FFF35D4E  F041              bset    #1, [r4].b
  FFF35D50  7FA8              setpsw  i
  FFF35D52  6601              mov.l   #0, r1
  FFF35D54  02                rts
