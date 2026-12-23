; ============================================================================
; Function: sub_FFF07097
; Address:  0xFFF07097 - 0xFFF070F8 (size=97 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0707E (sub_FFF06F87) [Code_Near_Call]
; ============================================================================

sub_FFF07097:
  ; XREF IN: 0xFFF0707E(Code_Near_Call)
  FFF07097  FB423B8A0000      mov.l   #byte_8A3B, r4  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0709D  F048              bclr    #0, [r4].b
  FFF0709F  FB5216DA0000      mov.l   #byte_DA16, r5  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF070A5  F041              bset    #1, [r4].b
  FFF070A7  3C5500            mov.b   #0, 5[r5]
  FFF070AA  7FB8              clrpsw  i
loc_FFF070AC:
  ; XREF IN: 0xFFF070B1(Code_Near_Jump)
  FFF070AC  FD6A05            mvfc    psw, r5
  FFF070AF  7D05              btst    #10h, r5
  FFF070B1  21FB              bne.b   loc_FFF070AC  ; XREF OUT: 0xFFF070AC:loc_FFF070AC
  FFF070B3  FB2E007008        mov.l   #ICU_IR_BASE, r2  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF070B8  F12842            bclr    #0, 42h[r2].b
  FFF070BB  7FA8              setpsw  i
  FFF070BD  FB52BE8A0000      mov.l   #byte_8ABE, r5  ; XREF OUT: 0x00008ABE:byte_8ABE
  FFF070C3  F05F              bclr    #7, [r5].b
  FFF070C5  FB52388A0000      mov.l   #byte_8A38, r5  ; XREF OUT: 0x00008A38:byte_8A38
  FFF070CB  5853              movu.b  [r5], r3
  FFF070CD  F442              btst    #2, [r4].b
  FFF070CF  200D              beq.b   loc_FFF070DC  ; XREF OUT: 0xFFF070DC:loc_FFF070DC
  FFF070D1  6655              mov.l   #5, r5
  FFF070D3  6103              cmp     #0, r3
  FFF070D5  211A              bne.b   loc_FFF070EF  ; XREF OUT: 0xFFF070EF:loc_FFF070EF
  FFF070D7  754514            mov.l   #14h, r5
  FFF070DA  2E15              bra.b   loc_FFF070EF  ; XREF OUT: 0xFFF070EF:loc_FFF070EF
loc_FFF070DC:
  ; XREF IN: 0xFFF070CF(Code_Near_Jump)
  FFF070DC  5E259B08          movu.w  1136h[r2], r5
  FFF070E0  5B55              movu.b  r5, r5
  FFF070E2  63C5              mul     #0Ch, r5
  FFF070E4  6885              shlr    #8, r5
  FFF070E6  6103              cmp     #0, r3
  FFF070E8  1D                bne.s   loc_FFF070ED  ; XREF OUT: 0xFFF070ED:loc_FFF070ED
  FFF070E9  715524            add     #24h, r5, r5 ; '$'
  FFF070EC  0B                bra.s   loc_FFF070EF  ; XREF OUT: 0xFFF070EF:loc_FFF070EF
loc_FFF070ED:
  ; XREF IN: 0xFFF070E8(Code_Near_Jump)
  FFF070ED  6295              add     #9, r5
loc_FFF070EF:
  ; XREF IN: 0xFFF070D5(Code_Near_Jump), 0xFFF070DA(Code_Near_Jump), 0xFFF070EC(Code_Near_Jump)
  FFF070EF  FB42418A0000      mov.l   #byte_8A41, r4  ; XREF OUT: 0x00008A41:byte_8A41
  FFF070F5  C345              mov.b   r5, [r4]
  FFF070F7  02                rts
