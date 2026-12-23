; ============================================================================
; Function: sub_FFF468B8
; Address:  0xFFF468B8 - 0xFFF4694A (size=146 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF44382 (sub_FFF44368) [Code_Near_Call]
;   <- 0xFFF4DC4D (sub_FFF4DC4D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF469CF (sub_FFF469CF) [Code_Near_Call]
;   -> 0xFFF4A5D5 (sub_FFF4A5D5) [Code_Near_Jump]
; ============================================================================

sub_FFF468B8:
  ; XREF IN: 0xFFF44382(Code_Near_Call), 0xFFF4DC4D(Code_Near_Call)
  FFF468B8  FB1214DD0000      mov.l   #byte_DD14, r1  ; XREF OUT: 0x0000DD14:byte_DD14
  FFF468BE  754313            mov.l   #13h, r3
  FFF468C1  754220            mov.l   #20h, r2 ; ' '
  FFF468C4  7F88              sstr.b
  FFF468C6  FB12480B0000      mov.l   #byte_B48, r1  ; XREF OUT: 0x00000B48:byte_B48
  FFF468CC  6693              mov.l   #9, r3
  FFF468CE  754220            mov.l   #20h, r2 ; ' '
  FFF468D1  7F88              sstr.b
  FFF468D3  FB12510B0000      mov.l   #byte_B51, r1  ; XREF OUT: 0x00000B51:byte_B51
  FFF468D9  6693              mov.l   #9, r3
  FFF468DB  754220            mov.l   #20h, r2 ; ' '
  FFF468DE  7F88              sstr.b
  FFF468E0  FB125A0B0000      mov.l   #byte_B5A, r1  ; XREF OUT: 0x00000B5A:byte_B5A
  FFF468E6  66A3              mov.l   #0Ah, r3
  FFF468E8  754220            mov.l   #20h, r2 ; ' '
  FFF468EB  7F88              sstr.b
  FFF468ED  FB12700B0000      mov.l   #byte_B70, r1  ; XREF OUT: 0x00000B70:byte_B70
  FFF468F3  75432B            mov.l   #2Bh, r3 ; '+'
  FFF468F6  754220            mov.l   #20h, r2 ; ' '
  FFF468F9  7F88              sstr.b
  FFF468FB  FB12640B0000      mov.l   #byte_B64, r1  ; XREF OUT: 0x00000B64:byte_B64
  FFF46901  6623              mov.l   #2, r3
  FFF46903  7542FF            mov.l   #-1, r2
  FFF46906  7F88              sstr.b
  FFF46908  FB12660B0000      mov.l   #byte_B66, r1  ; XREF OUT: 0x00000B66:byte_B66
  FFF4690E  6623              mov.l   #2, r3
  FFF46910  7542FF            mov.l   #-1, r2
  FFF46913  7F88              sstr.b
  FFF46915  FB42680B0000      mov.l   #byte_B68, r4  ; XREF OUT: 0x00000B68:byte_B68
  FFF4691B  F846FF            mov.l   #-1, [r4]
  FFF4691E  F94201FFFFFF7F    mov.l   #7FFFFFFFh, 4[r4]
  FFF46925  FB129B0B0000      mov.l   #byte_B9B, r1  ; XREF OUT: 0x00000B9B:byte_B9B
  FFF4692B  6643              mov.l   #4, r3
  FFF4692D  7542FF            mov.l   #-1, r2
  FFF46930  7F88              sstr.b
  FFF46932  FB42A40C0000      mov.l   #byte_CA4, r4  ; XREF OUT: 0x00000CA4:byte_CA4
  FFF46938  F84400            mov.b   #0, [r4]
  FFF4693B  399400            bsr.w   sub_FFF469CF  ; XREF OUT: 0xFFF469CF:sub_FFF469CF
  FFF4693E  FB42B40C0000      mov.l   #byte_CB4, r4  ; XREF OUT: 0x00000CB4:byte_CB4
  FFF46944  F84400            mov.b   #0, [r4]
  FFF46947  388E3C            bra.w   sub_FFF4A5D5  ; XREF OUT: 0xFFF4A5D5:sub_FFF4A5D5
