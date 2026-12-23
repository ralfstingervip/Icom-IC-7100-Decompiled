; ============================================================================
; Function: sub_FFF02753
; Address:  0xFFF02753 - 0xFFF02812 (size=191 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF365B6 (sub_FFF365A3) [Code_Near_Call]
; ============================================================================

sub_FFF02753:
  ; XREF IN: 0xFFF365B6(Code_Near_Call)
  FFF02753  6E25              pushm   r2-r5
  FFF02755  7FB8              clrpsw  i
loc_FFF02757:
  ; XREF IN: 0xFFF0275C(Code_Near_Jump)
  FFF02757  FD6A05            mvfc    psw, r5
  FFF0275A  7D05              btst    #10h, r5
  FFF0275C  21FB              bne.b   loc_FFF02757  ; XREF OUT: 0xFFF02757:loc_FFF02757
  FFF0275E  FB4E30C008        mov.l   #byte_8C030, r4  ; XREF OUT: 0x0008C030:byte_8C030
  FFF02763  5842              movu.b  [r4], r2
  FFF02765  7C01              btst    #0, r1
  FFF02767  FDE122            bmgeu   #1, r2
  FFF0276A  7A02              bclr    #0, r2
  FFF0276C  C342              mov.b   r2, [r4]
  FFF0276E  6811              shlr    #1, r1
  FFF02770  7802              bset    #0, r2
  FFF02772  03                nop
  FFF02773  03                nop
  FFF02774  03                nop
  FFF02775  03                nop
  FFF02776  03                nop
  FFF02777  03                nop
  FFF02778  03                nop
  FFF02779  03                nop
  FFF0277A  03                nop
  FFF0277B  03                nop
  FFF0277C  03                nop
  FFF0277D  03                nop
  FFF0277E  03                nop
  FFF0277F  03                nop
  FFF02780  C342              mov.b   r2, [r4]
  FFF02782  03                nop
  FFF02783  03                nop
  FFF02784  03                nop
  FFF02785  03                nop
  FFF02786  03                nop
  FFF02787  03                nop
  FFF02788  03                nop
  FFF02789  03                nop
  FFF0278A  03                nop
  FFF0278B  03                nop
  FFF0278C  03                nop
  FFF0278D  03                nop
  FFF0278E  03                nop
  FFF0278F  7C01              btst    #0, r1
  FFF02791  FDE122            bmgeu   #1, r2
  FFF02794  7A02              bclr    #0, r2
  FFF02796  C342              mov.b   r2, [r4]
  FFF02798  6811              shlr    #1, r1
  FFF0279A  7802              bset    #0, r2
  FFF0279C  03                nop
  FFF0279D  03                nop
  FFF0279E  03                nop
  FFF0279F  03                nop
  FFF027A0  03                nop
  FFF027A1  03                nop
  FFF027A2  03                nop
  FFF027A3  03                nop
  FFF027A4  03                nop
  FFF027A5  03                nop
  FFF027A6  03                nop
  FFF027A7  03                nop
  FFF027A8  03                nop
  FFF027A9  03                nop
  FFF027AA  C342              mov.b   r2, [r4]
  FFF027AC  03                nop
  FFF027AD  03                nop
  FFF027AE  03                nop
  FFF027AF  03                nop
  FFF027B0  03                nop
  FFF027B1  03                nop
  FFF027B2  03                nop
  FFF027B3  03                nop
  FFF027B4  03                nop
  FFF027B5  03                nop
  FFF027B6  03                nop
  FFF027B7  03                nop
  FFF027B8  03                nop
  FFF027B9  7C01              btst    #0, r1
  FFF027BB  FDE122            bmgeu   #1, r2
  FFF027BE  7A02              bclr    #0, r2
  FFF027C0  C342              mov.b   r2, [r4]
  FFF027C2  6811              shlr    #1, r1
  FFF027C4  7802              bset    #0, r2
  FFF027C6  03                nop
  FFF027C7  03                nop
  FFF027C8  03                nop
  FFF027C9  03                nop
  FFF027CA  03                nop
  FFF027CB  03                nop
  FFF027CC  03                nop
  FFF027CD  03                nop
  FFF027CE  03                nop
  FFF027CF  03                nop
  FFF027D0  03                nop
  FFF027D1  03                nop
  FFF027D2  03                nop
  FFF027D3  03                nop
  FFF027D4  C342              mov.b   r2, [r4]
  FFF027D6  03                nop
  FFF027D7  03                nop
  FFF027D8  03                nop
  FFF027D9  03                nop
  FFF027DA  03                nop
  FFF027DB  03                nop
  FFF027DC  03                nop
  FFF027DD  03                nop
  FFF027DE  03                nop
  FFF027DF  03                nop
  FFF027E0  03                nop
  FFF027E1  03                nop
  FFF027E2  03                nop
  FFF027E3  7C01              btst    #0, r1
  FFF027E5  FDE122            bmgeu   #1, r2
  FFF027E8  7A02              bclr    #0, r2
  FFF027EA  C342              mov.b   r2, [r4]
  FFF027EC  6811              shlr    #1, r1
  FFF027EE  7802              bset    #0, r2
  FFF027F0  03                nop
  FFF027F1  03                nop
  FFF027F2  03                nop
  FFF027F3  03                nop
  FFF027F4  03                nop
  FFF027F5  03                nop
  FFF027F6  03                nop
  FFF027F7  03                nop
  FFF027F8  03                nop
  FFF027F9  03                nop
  FFF027FA  03                nop
  FFF027FB  03                nop
  FFF027FC  03                nop
  FFF027FD  03                nop
  FFF027FE  C342              mov.b   r2, [r4]
  FFF02800  03                nop
  FFF02801  03                nop
  FFF02802  03                nop
  FFF02803  03                nop
  FFF02804  03                nop
  FFF02805  03                nop
  FFF02806  03                nop
  FFF02807  03                nop
  FFF02808  03                nop
  FFF02809  03                nop
  FFF0280A  03                nop
  FFF0280B  03                nop
  FFF0280C  03                nop
  FFF0280D  7FA8              setpsw  i
  FFF0280F  6F25              popm    r2-r5
  FFF02811  02                rts
