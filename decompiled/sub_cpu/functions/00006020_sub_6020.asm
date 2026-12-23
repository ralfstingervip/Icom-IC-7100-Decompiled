; ============================================================================
; Function: sub_6020
; Address:  0x00006020 - 0x00006098 (size=120 bytes, chunks=1)
; Callers (2):
;   <- 0x00004BE6 (sub_4BDC) [Code_Near_Call]
;   <- 0x00004BEC (sub_4BDC) [Code_Near_Call]
; ============================================================================

sub_6020:
  ; XREF IN: 0x00004BE6(Code_Near_Call), 0x00004BEC(Code_Near_Call)
  00006020  0480              orc     #0x80, ccr
  00006022  20E2              mov.b   @0xFFFFFFE2:8, r0h  ; XREF OUT: 0xFFFFFFE2
  00006024  1288              rotl.b  r0l
  00006026  6710              bst     #1, r0h
  00006028  7000              bset    #0, r0h
  0000602A  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  0000602C  7200              bclr    #0, r0h
  0000602E  0000              nop
  00006030  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006032  1288              rotl.b  r0l
  00006034  6710              bst     #1, r0h
  00006036  7000              bset    #0, r0h
  00006038  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  0000603A  7200              bclr    #0, r0h
  0000603C  0000              nop
  0000603E  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006040  1288              rotl.b  r0l
  00006042  6710              bst     #1, r0h
  00006044  7000              bset    #0, r0h
  00006046  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006048  7200              bclr    #0, r0h
  0000604A  0000              nop
  0000604C  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  0000604E  1288              rotl.b  r0l
  00006050  6710              bst     #1, r0h
  00006052  7000              bset    #0, r0h
  00006054  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006056  7200              bclr    #0, r0h
  00006058  0000              nop
  0000605A  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  0000605C  1288              rotl.b  r0l
  0000605E  6710              bst     #1, r0h
  00006060  7000              bset    #0, r0h
  00006062  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006064  7200              bclr    #0, r0h
  00006066  0000              nop
  00006068  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  0000606A  1288              rotl.b  r0l
  0000606C  6710              bst     #1, r0h
  0000606E  7000              bset    #0, r0h
  00006070  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006072  7200              bclr    #0, r0h
  00006074  0000              nop
  00006076  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006078  1288              rotl.b  r0l
  0000607A  6710              bst     #1, r0h
  0000607C  7000              bset    #0, r0h
  0000607E  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006080  7200              bclr    #0, r0h
  00006082  0000              nop
  00006084  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006086  1288              rotl.b  r0l
  00006088  6710              bst     #1, r0h
  0000608A  7000              bset    #0, r0h
  0000608C  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  0000608E  7200              bclr    #0, r0h
  00006090  0000              nop
  00006092  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006094  067F              andc    #0x7F, ccr
  00006096  5470              rts
