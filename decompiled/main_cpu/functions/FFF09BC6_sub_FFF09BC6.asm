; ============================================================================
; Function: sub_FFF09BC6
; Address:  0xFFF09BC6 - 0xFFF09BED (size=39 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1CF2E (sub_FFF1CF2E) [Code_Near_Call]
; ============================================================================

sub_FFF09BC6:
  ; XREF IN: 0xFFF7DB74(Data_Offset)
  FFF09BC6  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF09BCC  6621              mov.l   #2, r1
  FFF09BCE  F55402            btst    #4, 2[r5].b
  FFF09BD1  201B              beq.b   loc_FFF09BEC  ; XREF OUT: 0xFFF09BEC:loc_FFF09BEC
  FFF09BD3  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF09BD9  B0CD              movu.b  3[r4], r5
  FFF09BDB  6115              cmp     #1, r5
  FFF09BDD  2A0F              bgt.b   loc_FFF09BEC  ; XREF OUT: 0xFFF09BEC:loc_FFF09BEC
  FFF09BDF  6651              mov.l   #5, r1
  FFF09BE1  6105              cmp     #0, r5
  FFF09BE3  13                beq.s   loc_FFF09BE6  ; XREF OUT: 0xFFF09BE6:loc_FFF09BE6
  FFF09BE4  6641              mov.l   #4, r1
loc_FFF09BE6:
  ; XREF IN: 0xFFF09BE3(Code_Near_Jump)
  FFF09BE6  05483301          bsr.a   sub_FFF1CF2E  ; XREF OUT: 0xFFF1CF2E:sub_FFF1CF2E
  FFF09BEA  6601              mov.l   #0, r1
loc_FFF09BEC:
  ; XREF IN: 0xFFF09BD1(Code_Near_Jump), 0xFFF09BDD(Code_Near_Jump)
  FFF09BEC  02                rts
