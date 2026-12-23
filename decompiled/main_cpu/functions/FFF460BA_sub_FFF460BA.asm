; ============================================================================
; Function: sub_FFF460BA
; Address:  0xFFF460BA - 0xFFF46128 (size=110 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DC65 (sub_FFF4DC4D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4612F (sub_FFF4612F) [Code_Near_Call]
;   -> 0xFFF46148 (sub_FFF46148) [Code_Near_Call]
; ============================================================================

sub_FFF460BA:
  ; XREF IN: 0xFFF4DC65(Code_Near_Call)
  FFF460BA  7EA6              push.l  r6
  FFF460BC  FB42B7DC0000      mov.l   #byte_DCB7, r4  ; XREF OUT: 0x0000DCB7:byte_DCB7
  FFF460C2  F84400            mov.b   #0, [r4]
  FFF460C5  396A00            bsr.w   sub_FFF4612F  ; XREF OUT: 0xFFF4612F:sub_FFF4612F
  FFF460C8  398000            bsr.w   sub_FFF46148  ; XREF OUT: 0xFFF46148:sub_FFF46148
  FFF460CB  FB52BADC0000      mov.l   #byte_DCBA, r5  ; XREF OUT: 0x0000DCBA:byte_DCBA
  FFF460D1  F05E              bclr    #6, [r5].b
  FFF460D3  FB42BBDC0000      mov.l   #byte_DCBB, r4  ; XREF OUT: 0x0000DCBB:byte_DCBB
  FFF460D9  754614            mov.l   #14h, r6
  FFF460DC  F84400            mov.b   #0, [r4]
  FFF460DF  FB12BCDC0000      mov.l   #byte_DCBC, r1  ; XREF OUT: 0x0000DCBC:byte_DCBC
  FFF460E5  EF63              mov.l   r6, r3
  FFF460E7  754220            mov.l   #20h, r2 ; ' '
  FFF460EA  7F88              sstr.b
  FFF460EC  FB12D0DC0000      mov.l   #byte_DCD0, r1  ; XREF OUT: 0x0000DCD0:byte_DCD0
  FFF460F2  EF63              mov.l   r6, r3
  FFF460F4  754220            mov.l   #20h, r2 ; ' '
  FFF460F7  7F88              sstr.b
  FFF460F9  6605              mov.l   #0, r5
  FFF460FB  FB42E4DC0000      mov.l   #byte_DCE4, r4  ; XREF OUT: 0x0000DCE4:byte_DCE4
  FFF46101  C345              mov.b   r5, [r4]
  FFF46103  FB42E5DC0000      mov.l   #byte_DCE5, r4  ; XREF OUT: 0x0000DCE5:byte_DCE5
  FFF46109  C345              mov.b   r5, [r4]
  FFF4610B  FB12E6DC0000      mov.l   #byte_DCE6, r1  ; XREF OUT: 0x0000DCE6:byte_DCE6
  FFF46111  EF63              mov.l   r6, r3
  FFF46113  754220            mov.l   #20h, r2 ; ' '
  FFF46116  7F88              sstr.b
  FFF46118  FB12FADC0000      mov.l   #byte_DCFA, r1  ; XREF OUT: 0x0000DCFA:byte_DCFA
  FFF4611E  6663              mov.l   #6, r3
  FFF46120  754220            mov.l   #20h, r2 ; ' '
  FFF46123  7F88              sstr.b
  FFF46125  3F6601            rtsd    #4, r6-r6
