; ============================================================================
; Function: sub_FFF3B1A8
; Address:  0xFFF3B1A8 - 0xFFF3B1BC (size=91 bytes, chunks=2)
; Callees (2):
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF6B9D2 (sub_FFF6B9D2) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF3B1A8..0xFFF3B1BC ---
sub_FFF3B1A8:
  ; XREF IN: 0xFFF863E8(Data_Offset)
  FFF3B1A8  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B1AE  5845              movu.b  [r4], r5
  FFF3B1B0  6105              cmp     #0, r5
  FFF3B1B2  19                bne.s   loc_FFF3B1BB  ; XREF OUT: 0xFFF3B1BB:loc_FFF3B1BB
  FFF3B1B3  055DBBFF          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF3B1B7  049F0903          bra.a   loc_FFF6BB56  ; XREF OUT: 0xFFF6BB56:loc_FFF6BB56
loc_FFF3B1BB:
  ; XREF IN: 0xFFF3B1B2(Code_Near_Jump)
  FFF3B1BB  02                rts
; --- Chunk 0xFFF6BB56..0xFFF6BB9D ---
loc_FFF6BB56:
  ; XREF IN: 0xFFF3B1B7(Code_Near_Jump)
  FFF6BB56  7EA6              push.l  r6
  FFF6BB58  FB62B6220000      mov.l   #byte_22B6, r6  ; XREF OUT: 0x000022B6:byte_22B6
  FFF6BB5E  EF61              mov.l   r6, r1
  FFF6BB60  754315            mov.l   #15h, r3
  FFF6BB63  6602              mov.l   #0, r2
  FFF6BB65  7F88              sstr.b
  FFF6BB67  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6BB6D  B8C4              movu.w  4[r4], r4
  FFF6BB6F  FB2260130000      mov.l   #byte_1360, r2  ; XREF OUT: 0x00001360:byte_1360
  FFF6BB75  6434              and     #3, r4
  FFF6BB77  751430            mul     #30h, r4 ; '0'
  FFF6BB7A  4B42              add     r4, r2
  FFF6BB7C  B523              movu.b  14h[r2], r3
  FFF6BB7E  EF61              mov.l   r6, r1
  FFF6BB80  7F8F              smovf
  FFF6BB82  EF62              mov.l   r6, r2
  FFF6BB84  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6BB8A  3948FE            bsr.w   sub_FFF6B9D2  ; XREF OUT: 0xFFF6B9D2:sub_FFF6B9D2
  FFF6BB8D  EF63              mov.l   r6, r3
  FFF6BB8F  FB22A1220000      mov.l   #byte_22A1, r2  ; XREF OUT: 0x000022A1:byte_22A1
  FFF6BB95  FB128D220000      mov.l   #byte_228D, r1  ; XREF OUT: 0x0000228D:byte_228D
  FFF6BB9B  7EB6              pop     r6
