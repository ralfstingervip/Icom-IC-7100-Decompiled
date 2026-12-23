; ============================================================================
; Function: sub_FFF4DC4D
; Address:  0xFFF4DC4D - 0xFFF4DC97 (size=168 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF1BEA8 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (13):
;   -> 0xFFF468B8 (sub_FFF468B8) [Code_Near_Call]
;   -> 0xFFF4694A (sub_FFF4694A) [Code_Near_Call]
;   -> 0xFFF46A00 (sub_FFF46A00) [Code_Near_Call]
;   -> 0xFFF479F2 (sub_FFF479F2) [Code_Near_Call]
;   -> 0xFFF4AFB1 (sub_FFF4AFB1) [Code_Near_Call]
;   -> 0xFFF46128 (sub_FFF46128) [Code_Near_Call]
;   -> 0xFFF460BA (sub_FFF460BA) [Code_Near_Call]
;   -> 0xFFF5054D (sub_FFF5054D) [Code_Near_Call]
;   -> 0xFFF43AA4 (sub_FFF43AA4) [Code_Near_Call]
;   -> 0xFFF4E555 (sub_FFF4E555) [Code_Near_Call]
;   -> 0xFFF4F20F (sub_FFF4F20F) [Code_Near_Call]
;   -> 0xFFF4F32F (sub_FFF4F32F) [Code_Near_Call]
;   -> 0xFFF4F435 (sub_FFF4F435) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4DC4D..0xFFF4DC97 ---
sub_FFF4DC4D:
  ; XREF IN: 0xFFF1BEA8(Code_Near_Call)
  FFF4DC4D  056B8CFF          bsr.a   sub_FFF468B8  ; XREF OUT: 0xFFF468B8:sub_FFF468B8
  FFF4DC51  05F98CFF          bsr.a   sub_FFF4694A  ; XREF OUT: 0xFFF4694A:sub_FFF4694A
  FFF4DC55  05AB8DFF          bsr.a   sub_FFF46A00  ; XREF OUT: 0xFFF46A00:sub_FFF46A00
  FFF4DC59  05999DFF          bsr.a   sub_FFF479F2  ; XREF OUT: 0xFFF479F2:sub_FFF479F2
  FFF4DC5D  0554D3FF          bsr.a   sub_FFF4AFB1  ; XREF OUT: 0xFFF4AFB1:sub_FFF4AFB1
  FFF4DC61  05C784FF          bsr.a   sub_FFF46128  ; XREF OUT: 0xFFF46128:sub_FFF46128
  FFF4DC65  055584FF          bsr.a   sub_FFF460BA  ; XREF OUT: 0xFFF460BA:sub_FFF460BA
  FFF4DC69  FB42DDE90000      mov.l   #byte_E9DD, r4  ; XREF OUT: 0x0000E9DD:byte_E9DD
  FFF4DC6F  F84400            mov.b   #0, [r4]
  FFF4DC72  05DB2800          bsr.a   sub_FFF5054D  ; XREF OUT: 0xFFF5054D:sub_FFF5054D
  FFF4DC76  052E5EFF          bsr.a   sub_FFF43AA4  ; XREF OUT: 0xFFF43AA4:sub_FFF43AA4
  FFF4DC7A  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF4DC80  B059              movu.b  1[r5], r1
  FFF4DC82  6602              mov.l   #0, r2
  FFF4DC84  39D108            bsr.w   sub_FFF4E555  ; XREF OUT: 0xFFF4E555:sub_FFF4E555
  FFF4DC87  05881500          bsr.a   sub_FFF4F20F  ; XREF OUT: 0xFFF4F20F:sub_FFF4F20F
  FFF4DC8B  05A41600          bsr.a   sub_FFF4F32F  ; XREF OUT: 0xFFF4F32F:sub_FFF4F32F
  FFF4DC8F  05A61700          bsr.a   sub_FFF4F435  ; XREF OUT: 0xFFF4F435:sub_FFF4F435
  FFF4DC93  04CF0E00          bra.a   loc_FFF4EB62  ; XREF OUT: 0xFFF4EB62:loc_FFF4EB62
; --- Chunk 0xFFF4EB62..0xFFF4EBC0 ---
loc_FFF4EB62:
  ; XREF IN: 0xFFF4DC93(Code_Near_Jump)
  FFF4EB62  6605              mov.l   #0, r5
  FFF4EB64  FB4201E70000      mov.l   #byte_E701, r4  ; XREF OUT: 0x0000E701:byte_E701
  FFF4EB6A  C345              mov.b   r5, [r4]
  FFF4EB6C  FB4202E70000      mov.l   #byte_E702, r4  ; XREF OUT: 0x0000E702:byte_E702
  FFF4EB72  C345              mov.b   r5, [r4]
  FFF4EB74  FB4200E70000      mov.l   #byte_E700, r4  ; XREF OUT: 0x0000E700:byte_E700
  FFF4EB7A  C345              mov.b   r5, [r4]
  FFF4EB7C  FB42FFE60000      mov.l   #byte_E6FF, r4  ; XREF OUT: 0x0000E6FF:byte_E6FF
  FFF4EB82  C345              mov.b   r5, [r4]
  FFF4EB84  FB52E0E90000      mov.l   #byte_E9E0, r5  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF4EB8A  F05F              bclr    #7, [r5].b
  FFF4EB8C  F05C              bclr    #4, [r5].b
  FFF4EB8E  FB52E5E60000      mov.l   #byte_E6E5, r5  ; XREF OUT: 0x0000E6E5:byte_E6E5
  FFF4EB94  F854FF            mov.b   #-1, [r5]
  FFF4EB97  FB12E7E60000      mov.l   #byte_E6E7, r1  ; XREF OUT: 0x0000E6E7:byte_E6E7
  FFF4EB9D  754318            mov.l   #18h, r3
  FFF4EBA0  7542FF            mov.l   #-1, r2
  FFF4EBA3  7F88              sstr.b
  FFF4EBA5  6605              mov.l   #0, r5
  FFF4EBA7  FB4204E70000      mov.l   #byte_E704, r4  ; XREF OUT: 0x0000E704:byte_E704
  FFF4EBAD  C345              mov.b   r5, [r4]
  FFF4EBAF  FB4205E70000      mov.l   #byte_E705, r4  ; XREF OUT: 0x0000E705:byte_E705
  FFF4EBB5  C345              mov.b   r5, [r4]
  FFF4EBB7  FB4206E70000      mov.l   #byte_E706, r4  ; XREF OUT: 0x0000E706:byte_E706
  FFF4EBBD  C345              mov.b   r5, [r4]
  FFF4EBBF  02                rts
