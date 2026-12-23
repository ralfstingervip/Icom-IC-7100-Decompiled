; ============================================================================
; Function: sub_FFF47E18
; Address:  0xFFF47E18 - 0xFFF47EA3 (size=139 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF47D49 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF48059 (sub_FFF4804F) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF480C4 (sub_FFF480C4) [Code_Near_Call]
;   -> 0xFFF48109 (sub_FFF48109) [Code_Near_Call]
;   -> 0xFFF48131 (sub_FFF48131) [Code_Near_Call]
;   -> 0xFFF48264 (sub_FFF48264) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF47E18:
  ; XREF IN: 0xFFF47D49(Code_Near_Call), 0xFFF48059(Code_Near_Call)
  FFF47E18  6E6A              pushm   r6-r10
  FFF47E1A  FBA2A2E20000      mov.l   #byte_E2A2, r10  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF47E20  EF39              mov.l   r3, r9
  FFF47E22  EF17              mov.l   r1, r7
  FFF47E24  EF26              mov.l   r2, r6
  FFF47E26  EFA1              mov.l   r10, r1
  FFF47E28  FB2291CCF9FF      mov.l   #unk_FFF9CC91, r2  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF47E2E  754313            mov.l   #13h, r3
  FFF47E31  EF48              mov.l   r4, r8
  FFF47E33  7F8F              smovf
  FFF47E35  EF71              mov.l   r7, r1
  FFF47E37  5B62              movu.b  r6, r2
  FFF47E39  398B02            bsr.w   sub_FFF480C4  ; XREF OUT: 0xFFF480C4:sub_FFF480C4
  FFF47E3C  6111              cmp     #1, r1
  FFF47E3E  205E              beq.b   loc_FFF47E9C  ; XREF OUT: 0xFFF47E9C:loc_FFF47E9C
  FFF47E40  754356            mov.l   #56h, r3 ; 'V'
  FFF47E43  6622              mov.l   #2, r2
  FFF47E45  EF71              mov.l   r7, r1
  FFF47E47  39C202            bsr.w   sub_FFF48109  ; XREF OUT: 0xFFF48109:sub_FFF48109
  FFF47E4A  6111              cmp     #1, r1
  FFF47E4C  1A                bne.s   loc_FFF47E56  ; XREF OUT: 0xFFF47E56:loc_FFF47E56
  FFF47E4D  6108              cmp     #0, r8
  FFF47E4F  204D              beq.b   loc_FFF47E9C  ; XREF OUT: 0xFFF47E9C:loc_FFF47E9C
  FFF47E51  F88401            mov.b   #1, [r8]
  FFF47E54  2E48              bra.b   loc_FFF47E9C  ; XREF OUT: 0xFFF47E9C:loc_FFF47E9C
loc_FFF47E56:
  ; XREF IN: 0xFFF47E4C(Code_Near_Jump)
  FFF47E56  6632              mov.l   #3, r2
  FFF47E58  EF71              mov.l   r7, r1
  FFF47E5A  39D702            bsr.w   sub_FFF48131  ; XREF OUT: 0xFFF48131:sub_FFF48131
  FFF47E5D  6111              cmp     #1, r1
  FFF47E5F  203D              beq.b   loc_FFF47E9C  ; XREF OUT: 0xFFF47E9C:loc_FFF47E9C
  FFF47E61  6652              mov.l   #5, r2
  FFF47E63  EF71              mov.l   r7, r1
  FFF47E65  39FF03            bsr.w   sub_FFF48264  ; XREF OUT: 0xFFF48264:sub_FFF48264
  FFF47E68  6111              cmp     #1, r1
  FFF47E6A  2032              beq.b   loc_FFF47E9C  ; XREF OUT: 0xFFF47E9C:loc_FFF47E9C
  FFF47E6C  6108              cmp     #0, r8
  FFF47E6E  2013              beq.b   loc_FFF47E81  ; XREF OUT: 0xFFF47E81:loc_FFF47E81
  FFF47E70  754341            mov.l   #41h, r3 ; 'A'
  FFF47E73  6622              mov.l   #2, r2
  FFF47E75  EF71              mov.l   r7, r1
  FFF47E77  399202            bsr.w   sub_FFF48109  ; XREF OUT: 0xFFF48109:sub_FFF48109
  FFF47E7A  6111              cmp     #1, r1
  FFF47E7C  2120              bne.b   loc_FFF47E9C  ; XREF OUT: 0xFFF47E9C:loc_FFF47E9C
  FFF47E7E  F88402            mov.b   #2, [r8]
loc_FFF47E81:
  ; XREF IN: 0xFFF47E6E(Code_Near_Jump)
  FFF47E81  6606              mov.l   #0, r6
  FFF47E83  EFA1              mov.l   r10, r1
  FFF47E85  754313            mov.l   #13h, r3
  FFF47E88  EF92              mov.l   r9, r2
  FFF47E8A  05713703          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF47E8E  6101              cmp     #0, r1
  FFF47E90  200E              beq.b   loc_FFF47E9E  ; XREF OUT: 0xFFF47E9E:loc_FFF47E9E
  FFF47E92  EFA2              mov.l   r10, r2
  FFF47E94  754313            mov.l   #13h, r3
  FFF47E97  EF91              mov.l   r9, r1
  FFF47E99  7F8F              smovf
  FFF47E9B  0B                bra.s   loc_FFF47E9E  ; XREF OUT: 0xFFF47E9E:loc_FFF47E9E
loc_FFF47E9C:
  ; XREF IN: 0xFFF47E3E(Code_Near_Jump), 0xFFF47E4F(Code_Near_Jump), 0xFFF47E54(Code_Near_Jump), 0xFFF47E5F(Code_Near_Jump), 0xFFF47E6A(Code_Near_Jump), 0xFFF47E7C(Code_Near_Jump)
  FFF47E9C  6616              mov.l   #1, r6
loc_FFF47E9E:
  ; XREF IN: 0xFFF47E90(Code_Near_Jump), 0xFFF47E9B(Code_Near_Jump)
  FFF47E9E  EF61              mov.l   r6, r1
  FFF47EA0  3F6A05            rtsd    #14h, r6-r10
