; ============================================================================
; Function: sub_FFF03932
; Address:  0xFFF03932 - 0xFFF03979 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF03FE5 (sub_FFF03F52) [Code_Near_Call]
; ============================================================================

sub_FFF03932:
  ; XREF IN: 0xFFF03FE5(Code_Near_Call)
  FFF03932  5F11              movu.w  r1, r1
  FFF03934  6604              mov.l   #0, r4
  FFF03936  75511C            cmp     #1Ch, r1
  FFF03939  2018              beq.b   loc_FFF03951  ; XREF OUT: 0xFFF03951:loc_FFF03951
  FFF0393B  755124            cmp     #24h, r1 ; '$'
  FFF0393E  201B              beq.b   loc_FFF03959  ; XREF OUT: 0xFFF03959:loc_FFF03959
  FFF03940  75512C            cmp     #2Ch, r1 ; ','
  FFF03943  201E              beq.b   loc_FFF03961  ; XREF OUT: 0xFFF03961:loc_FFF03961
  FFF03945  75513C            cmp     #3Ch, r1 ; '<'
  FFF03948  2021              beq.b   loc_FFF03969  ; XREF OUT: 0xFFF03969:loc_FFF03969
  FFF0394A  755146            cmp     #46h, r1 ; 'F'
  FFF0394D  2023              beq.b   loc_FFF03970  ; XREF OUT: 0xFFF03970:loc_FFF03970
  FFF0394F  2E27              bra.b   loc_FFF03976  ; XREF OUT: 0xFFF03976:loc_FFF03976
loc_FFF03951:
  ; XREF IN: 0xFFF03939(Code_Near_Jump)
  FFF03951  FB42DFD40000      mov.l   #byte_D4DF, r4  ; XREF OUT: 0x0000D4DF:byte_D4DF
  FFF03957  2E1F              bra.b   loc_FFF03976  ; XREF OUT: 0xFFF03976:loc_FFF03976
loc_FFF03959:
  ; XREF IN: 0xFFF0393E(Code_Near_Jump)
  FFF03959  FB42E7D40000      mov.l   #byte_D4E7, r4  ; XREF OUT: 0x0000D4E7:byte_D4E7
  FFF0395F  2E17              bra.b   loc_FFF03976  ; XREF OUT: 0xFFF03976:loc_FFF03976
loc_FFF03961:
  ; XREF IN: 0xFFF03943(Code_Near_Jump)
  FFF03961  FB42EFD40000      mov.l   #byte_D4EF, r4  ; XREF OUT: 0x0000D4EF:byte_D4EF
  FFF03967  2E0F              bra.b   loc_FFF03976  ; XREF OUT: 0xFFF03976:loc_FFF03976
loc_FFF03969:
  ; XREF IN: 0xFFF03948(Code_Near_Jump)
  FFF03969  FB42F7D40000      mov.l   #byte_D4F7, r4  ; XREF OUT: 0x0000D4F7:byte_D4F7
  FFF0396F  0F                bra.s   loc_FFF03976  ; XREF OUT: 0xFFF03976:loc_FFF03976
loc_FFF03970:
  ; XREF IN: 0xFFF0394D(Code_Near_Jump)
  FFF03970  FB42FFD40000      mov.l   #byte_D4FF, r4  ; XREF OUT: 0x0000D4FF:byte_D4FF
loc_FFF03976:
  ; XREF IN: 0xFFF0394F(Code_Near_Jump), 0xFFF03957(Code_Near_Jump), 0xFFF0395F(Code_Near_Jump), 0xFFF03967(Code_Near_Jump), 0xFFF0396F(Code_Near_Jump)
  FFF03976  EF41              mov.l   r4, r1
  FFF03978  02                rts
