; ============================================================================
; Function: sub_FFF10B63
; Address:  0xFFF10B63 - 0xFFF10BE0 (size=125 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF10B56 (sub_FFF10B47) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF10C0D (sub_FFF10C0D) [Code_Near_Call]
;   -> 0xFFF10D96 (sub_FFF10D96) [Code_Near_Call]
;   -> 0xFFF10E72 (sub_FFF10E72) [Code_Near_Call]
;   -> 0xFFF0E4D1 (sub_FFF0E4D1) [Code_Near_Call]
;   -> 0xFFF10BE0 (sub_FFF10BE0) [Code_Near_Call]
; ============================================================================

sub_FFF10B63:
  ; XREF IN: 0xFFF10B56(Code_Near_Call)
  FFF10B63  7EA6              push.l  r6
  FFF10B65  6040              sub     #4, sp
  FFF10B67  39A600            bsr.w   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF10B6A  72151027          add     #2710h, r1, r5
  FFF10B6E  E305              mov.l   r5, 4+var_4[sp]
  FFF10B70  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF10B76  6636              mov.l   #3, r6
  FFF10B78  F456              btst    #6, [r5].b
  FFF10B7A  13                beq.s   loc_FFF10B7D  ; XREF OUT: 0xFFF10B7D:loc_FFF10B7D
  FFF10B7B  6606              mov.l   #0, r6
loc_FFF10B7D:
  ; XREF IN: 0xFFF10B7A(Code_Near_Jump)
  FFF10B7D  EF01              mov.l   sp, r1
  FFF10B7F  EF62              mov.l   r6, r2
  FFF10B81  391502            bsr.w   sub_FFF10D96  ; XREF OUT: 0xFFF10D96:sub_FFF10D96
  FFF10B84  FB5214DEF7FF      mov.l   #unk_FFF7DE14, r5  ; XREF OUT: 0xFFF7DE14:unk_FFF7DE14
  FFF10B8A  6C36              shll    #3, r6
  FFF10B8C  4B65              add     r6, r5
  FFF10B8E  EC51              mov.l   [r5], r1
  FFF10B90  39E202            bsr.w   sub_FFF10E72  ; XREF OUT: 0xFFF10E72:sub_FFF10E72
  FFF10B93  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10B99  EF12              mov.l   r1, r2
  FFF10B9B  F457              btst    #7, [r5].b
  FFF10B9D  FCDB32            scgeu.l r3
  FFF10BA0  EF01              mov.l   sp, r1
  FFF10BA2  052FD9FF          bsr.a   sub_FFF0E4D1  ; XREF OUT: 0xFFF0E4D1:sub_FFF0E4D1
  FFF10BA6  EC05              mov.l   4+var_4[sp], r5
  FFF10BA8  FBF2CFC00000      mov.l   #byte_C0CF, r15  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF10BAE  7251F0D8          add     #-2710h, r5, r1
  FFF10BB2  DF11              mov.w   r1, r1
  FFF10BB4  FB4A0627          mov.l   #2706h, r4
  FFF10BB8  F4F6              btst    #6, [r15].b
  FFF10BBA  15                beq.s   loc_FFF10BBF  ; XREF OUT: 0xFFF10BBF:loc_FFF10BBF
  FFF10BBB  FB4A0F27          mov.l   #270Fh, r4
loc_FFF10BBF:
  ; XREF IN: 0xFFF10BBA(Code_Near_Jump)
  FFF10BBF  4741              cmp     r4, r1
  FFF10BC1  2B05              ble.b   loc_FFF10BC6  ; XREF OUT: 0xFFF10BC6:loc_FFF10BC6
  FFF10BC3  EF41              mov.l   r4, r1
  FFF10BC5  09                bra.s   loc_FFF10BCE  ; XREF OUT: 0xFFF10BCE:loc_FFF10BCE
loc_FFF10BC6:
  ; XREF IN: 0xFFF10BC1(Code_Near_Jump)
  FFF10BC6  FC0745            neg     r4, r5
  FFF10BC9  FC1315            max     r1, r5
  FFF10BCC  EF51              mov.l   r5, r1
loc_FFF10BCE:
  ; XREF IN: 0xFFF10BC5(Code_Near_Jump)
  FFF10BCE  DF11              mov.w   r1, r1
  FFF10BD0  391000            bsr.w   sub_FFF10BE0  ; XREF OUT: 0xFFF10BE0:sub_FFF10BE0
  FFF10BD3  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF10BD9  F057              bset    #7, [r5].b
  FFF10BDB  F054              bset    #4, [r5].b
  FFF10BDD  3F6602            rtsd    #8, r6-r6
