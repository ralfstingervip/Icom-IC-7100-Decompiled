; ============================================================================
; Function: sub_FFF05D96
; Address:  0xFFF05D96 - 0xFFF05DDC (size=70 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF067D6 (sub_FFF067C5) [Code_Near_Call]
; Callees (2):
;   -> 0xFFFFC82E (sub_FFFFC82E) [Code_Near_Call]
;   -> 0xFFFFC82E (sub_FFFFC82E) [Code_Near_Jump]
; ============================================================================

sub_FFF05D96:
  ; XREF IN: 0xFFF067D6(Code_Near_Call)
  FFF05D96  7EA6              push.l  r6
  FFF05D98  7541FE            mov.l   #-2, r1
  FFF05D9B  05936A0F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05D9F  6604              mov.l   #0, r4
  FFF05DA1  714604            add     #4, r4, r6
  FFF05DA4  4346              sub     r4, r6
  FFF05DA6  FDA861            shar    #8, r6, r1
  FFF05DA9  5B11              movu.b  r1, r1
  FFF05DAB  05836A0F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05DAF  5B61              movu.b  r6, r1
  FFF05DB1  057D6A0F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05DB5  FB621C1DF8FF      mov.l   #unk_FFF81D1C, r6  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF05DBB  5A61880D          movu.b  0D88h[r6], r1
  FFF05DBF  056F6A0F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05DC3  5A61680D          movu.b  0D68h[r6], r1
  FFF05DC7  05676A0F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05DCB  5A61480D          movu.b  0D48h[r6], r1
  FFF05DCF  055F6A0F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF05DD3  7541FD            mov.l   #-3, r1
  FFF05DD6  7EB6              pop     r6
  FFF05DD8  04566A0F          bra.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
