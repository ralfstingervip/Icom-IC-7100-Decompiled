; ============================================================================
; Function: sub_FFF4DBF6
; Address:  0xFFF4DBF6 - 0xFFF4DC43 (size=77 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C7A2 (sub_FFF1C774) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF4DF2A (sub_FFF4DF2A) [Code_Near_Call]
;   -> 0xFFF4EE96 (sub_FFF4EE96) [Code_Near_Call]
;   -> 0xFFF59A9E (sub_FFF59A9E) [Code_Near_Call]
;   -> 0xFFF5A8A8 (sub_FFF5A8A8) [Code_Near_Call]
;   -> 0xFFF449D0 (sub_FFF449D0) [Code_Near_Call]
;   -> 0xFFF449B5 (sub_FFF449B5) [Code_Near_Jump]
; Strings referenced (1):
;   0xFFF9CD27: '                    '
; ============================================================================

sub_FFF4DBF6:
  ; XREF IN: 0xFFF1C7A2(Code_Near_Call)
  FFF4DBF6  6E67              pushm   r6-r7
  FFF4DBF8  5B11              movu.b  r1, r1
  FFF4DBFA  6101              cmp     #0, r1
  FFF4DBFC  2128              bne.b   loc_FFF4DC24  ; XREF OUT: 0xFFF4DC24:loc_FFF4DC24
  FFF4DBFE  6616              mov.l   #1, r6
  FFF4DC00  FB7227CDF9FF      mov.l   #asc_FFF9CD27, r7; "                    "  ; XREF OUT: 0xFFF9CD27:asc_FFF9CD27
loc_FFF4DC06:
  ; XREF IN: 0xFFF4DC11(Code_Near_Jump)
  FFF4DC06  EF62              mov.l   r6, r2
  FFF4DC08  EF71              mov.l   r7, r1
  FFF4DC0A  6216              add     #1, r6
  FFF4DC0C  391E03            bsr.w   sub_FFF4DF2A  ; XREF OUT: 0xFFF4DF2A:sub_FFF4DF2A
  FFF4DC0F  6156              cmp     #5, r6
  FFF4DC11  2BF5              ble.b   loc_FFF4DC06  ; XREF OUT: 0xFFF4DC06:loc_FFF4DC06
  FFF4DC13  FB125BC30000      mov.l   #byte_C35B, r1  ; XREF OUT: 0x0000C35B:byte_C35B
  FFF4DC19  EF72              mov.l   r7, r2
  FFF4DC1B  754314            mov.l   #14h, r3
  FFF4DC1E  7F8F              smovf
  FFF4DC20  05761200          bsr.a   sub_FFF4EE96  ; XREF OUT: 0xFFF4EE96:sub_FFF4EE96
loc_FFF4DC24:
  ; XREF IN: 0xFFF4DBFC(Code_Near_Jump)
  FFF4DC24  057ABE00          bsr.a   sub_FFF59A9E  ; XREF OUT: 0xFFF59A9E:sub_FFF59A9E
  FFF4DC28  0580CC00          bsr.a   sub_FFF5A8A8  ; XREF OUT: 0xFFF5A8A8:sub_FFF5A8A8
  FFF4DC2C  6601              mov.l   #0, r1
  FFF4DC2E  05A26DFF          bsr.a   sub_FFF449D0  ; XREF OUT: 0xFFF449D0:sub_FFF449D0
  FFF4DC32  FB527EDB0000      mov.l   #byte_DB7E, r5  ; XREF OUT: 0x0000DB7E:byte_DB7E
  FFF4DC38  F452              btst    #2, [r5].b
  FFF4DC3A  FCDB12            scgeu.l r1
  FFF4DC3D  6F67              popm    r6-r7
  FFF4DC3F  04766DFF          bra.a   sub_FFF449B5  ; XREF OUT: 0xFFF449B5:sub_FFF449B5
