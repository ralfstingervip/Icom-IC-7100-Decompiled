; ============================================================================
; Function: sub_FFF4361A
; Address:  0xFFF4361A - 0xFFF436EB (size=209 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF383EA (sub_FFF383DE) [Code_Near_Call]
;   <- 0xFFF439D9 (sub_FFF4394F) [Code_Near_Call]
; Callees (17):
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF17D3C (sub_FFF17D3C) [Code_Near_Call]
;   -> 0xFFF238F8 (sub_FFF238F8) [Code_Near_Call]
;   -> 0xFFF1F5D7 (sub_FFF1F5D7) [Code_Near_Call]
;   -> 0xFFF0589B (sub_FFF0589B) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF3DA0B (sub_FFF3DA0B) [Code_Near_Call]
;   -> 0xFFF34AA5 (sub_FFF34AA5) [Code_Near_Call]
;   -> 0xFFF3EFFB (sub_FFF3EFFB) [Code_Near_Call]
;   -> 0xFFF43768 (sub_FFF43768) [Code_Near_Call]
;   -> 0xFFF4384F (sub_FFF4384F) [Code_Near_Call]
;   -> 0xFFF3EF09 (sub_FFF3EF09) [Code_Near_Call]
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF4361A:
  ; XREF IN: 0xFFF383EA(Code_Near_Call), 0xFFF439D9(Code_Near_Call)
  FFF4361A  7EA6              push.l  r6
  FFF4361C  056F6BFF          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF43620  058832FF          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF43624  051847FD          bsr.a   sub_FFF17D3C  ; XREF OUT: 0xFFF17D3C:sub_FFF17D3C
  FFF43628  05D002FE          bsr.a   sub_FFF238F8  ; XREF OUT: 0xFFF238F8:sub_FFF238F8
  FFF4362C  05ABBFFD          bsr.a   sub_FFF1F5D7  ; XREF OUT: 0xFFF1F5D7:sub_FFF1F5D7
  FFF43630  056B22FC          bsr.a   sub_FFF0589B  ; XREF OUT: 0xFFF0589B:sub_FFF0589B
  FFF43634  05372C02          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF43638  053BBB02          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF4363C  05BA5202          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF43640  05CBA3FF          bsr.a   sub_FFF3DA0B  ; XREF OUT: 0xFFF3DA0B:sub_FFF3DA0B
  FFF43644  056114FF          bsr.a   sub_FFF34AA5  ; XREF OUT: 0xFFF34AA5:sub_FFF34AA5
  FFF43648  FB6206BC0000      mov.l   #byte_BC06, r6  ; XREF OUT: 0x0000BC06:byte_BC06
  FFF4364E  5A652D03          movu.b  32Dh[r6], r5
  FFF43652  C365              mov.b   r5, [r6]
  FFF43654  6105              cmp     #0, r5
  FFF43656  17                beq.s   loc_FFF4365D  ; XREF OUT: 0xFFF4365D:loc_FFF4365D
  FFF43657  6601              mov.l   #0, r1
  FFF43659  05A2B9FF          bsr.a   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
loc_FFF4365D:
  ; XREF IN: 0xFFF43656(Code_Near_Jump)
  FFF4365D  FA642E0301        mov.b   #1, 32Eh[r6]
  FFF43662  390601            bsr.w   sub_FFF43768  ; XREF OUT: 0xFFF43768:sub_FFF43768
  FFF43665  FB22BED30000      mov.l   #byte_D3BE, r2  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF4366B  FB12B9BB0000      mov.l   #byte_BBB9, r1  ; XREF OUT: 0x0000BBB9:byte_BBB9
  FFF43671  754349            mov.l   #49h, r3 ; 'I'
  FFF43674  7F8F              smovf
  FFF43676  FB4207D40000      mov.l   #byte_D407, r4  ; XREF OUT: 0x0000D407:byte_D407
  FFF4367C  FB5202BC0000      mov.l   #byte_BC02, r5  ; XREF OUT: 0x0000BC02:byte_BC02
  FFF43682  E045              mov.l   [r4], [r5]
  FFF43684  FB1203BE0000      mov.l   #byte_BE03, r1  ; XREF OUT: 0x0000BE03:byte_BE03
  FFF4368A  FB22A3BD0000      mov.l   #byte_BDA3, r2  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF43690  754318            mov.l   #18h, r3
  FFF43693  7F8F              smovf
  FFF43695  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF4369B  F04F              bclr    #7, [r4].b
  FFF4369D  59454A            movu.b  4Ah[r4], r5
  FFF436A0  F04E              bclr    #6, [r4].b
  FFF436A2  75251F            and     #1Fh, r5
  FFF436A5  C7454A            mov.b   r5, 4Ah[r4]
  FFF436A8  FB225DCCF9FF      mov.l   #unk_FFF9CC5D, r2  ; XREF OUT: 0xFFF9CC5D:unk_FFF9CC5D
  FFF436AE  FB12BFD30000      mov.l   #byte_D3BF, r1  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF436B4  754324            mov.l   #24h, r3 ; '$'
  FFF436B7  7F8F              smovf
  FFF436B9  FB421476F8FF      mov.l   #unk_FFF87614, r4  ; XREF OUT: 0xFFF87614:unk_FFF87614
  FFF436BF  5A632F03          movu.b  32Fh[r6], r3
  FFF436C3  FB22BFD30000      mov.l   #byte_D3BF, r2  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF436C9  FE6345            mov.l   [r3, r4], r5
  FFF436CC  712124            add     #24h, r2, r1 ; '$'
  FFF436CF  E325              mov.l   r5, [r2]
  FFF436D1  754324            mov.l   #24h, r3 ; '$'
  FFF436D4  7F8F              smovf
  FFF436D6  6611              mov.l   #1, r1
  FFF436D8  397701            bsr.w   sub_FFF4384F  ; XREF OUT: 0xFFF4384F:sub_FFF4384F
  FFF436DB  052EB8FF          bsr.a   sub_FFF3EF09  ; XREF OUT: 0xFFF3EF09:sub_FFF3EF09
  FFF436DF  05F78BFF          bsr.a   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
  FFF436E3  6601              mov.l   #0, r1
  FFF436E5  7EB6              pop     r6
  FFF436E7  04068AFF          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
